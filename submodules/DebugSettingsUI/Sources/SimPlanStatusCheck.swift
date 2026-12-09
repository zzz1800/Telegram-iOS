import Foundation
import UIKit
import SwiftSignalKit
import Display
import TelegramCore
import ComponentFlow
import AccountContext
import AlertComponent

// TGTranslate: the original SimPlanStatusCheck.swift drives CoreTelephony APIs that exist only in the iOS 27 SDK
// (`CTCellularPlanStatus.authorizationStatus`, `.requestAuthorization`, `.hint`, and the
// `CTCellularPlanStatusAuthorization` / `CTCellularPlanStatusAvailability` / `CTCellularPlanStatusAvailabilityConfidence`
// types). This build is compiled against an older SDK, where none of them are declared, so the debug entry point
// stays in place but only reports that the check is unavailable.
func presentSimPlanStatusCheck(context: AccountContext, present: @escaping (ViewController) -> Void) {
    present(AlertScreen(context: context, content: [
        AnyComponentWithIdentity(id: "title", component: AnyComponent(AlertTitleComponent(title: "SIM Plan Check"))),
        AnyComponentWithIdentity(id: "text", component: AnyComponent(AlertTextComponent(content: .plain("Not available in this build (the check needs the iOS 27 SDK)."))))
    ], actions: [.init(title: "OK", type: .default)]))
}
