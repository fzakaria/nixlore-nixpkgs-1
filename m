From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden: 2023.10.1 -> 2023.12.0
Date: Sun, 10 Dec 2023 00:31:19 +0000
Message-ID: <272541.c1848795233@nixpkgs.nixlore.dev>
In-Reply-To: <272541@nixpkgs.nixlore.dev>
References: <272541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272541#issuecomment-1848795233
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if the following errors are related to using electron 26
```
01:28:13.617 › TypeError: Cannot read properties of undefined (reading 'deleteBiometricKey')
    at BiometricsService.<anonymous> (/nix/store/n501n5zszk113sq0wiyv47cxlqavhqgp-bitwarden-2023.12.0/opt/Bitwarden/resources/app.asar/main.js:48310:55)
    at Generator.next (<anonymous>)
    at /nix/store/n501n5zszk113sq0wiyv47cxlqavhqgp-bitwarden-2023.12.0/opt/Bitwarden/resources/app.asar/main.js:48218:71
    at new Promise (<anonymous>)
    at biometrics_service_awaiter (/nix/store/n501n5zszk113sq0wiyv47cxlqavhqgp-bitwarden-2023.12.0/opt/Bitwarden/resources/app.asar/main.js:48214:12)
    at BiometricsService.deleteBiometricKey (/nix/store/n501n5zszk113sq0wiyv47cxlqavhqgp-bitwarden-2023.12.0/opt/Bitwarden/resources/app.asar/main.js:48308:16)
    at DesktopCredentialStorageListener.<anonymous> (/nix/store/n501n5zszk113sq0wiyv47cxlqavhqgp-bitwarden-2023.12.0/opt/Bitwarden/resources/app.asar/main.js:48517:45)
    at Generator.next (<anonymous>)
    at /nix/store/n501n5zszk113sq0wiyv47cxlqavhqgp-bitwarden-2023.12.0/opt/Bitwarden/resources/app.asar/main.js:48394:71
    at new Promise (<anonymous>)
01:28:13.618 › TypeError: Cannot read properties of undefined (reading 'deleteBiometricKey')
    at BiometricsService.<anonymous> (/nix/store/n501n5zszk113sq0wiyv47cxlqavhqgp-bitwarden-2023.12.0/opt/Bitwarden/resources/app.asar/main.js:48310:55)
    at Generator.next (<anonymous>)
    at /nix/store/n501n5zszk113sq0wiyv47cxlqavhqgp-bitwarden-2023.12.0/opt/Bitwarden/resources/app.asar/main.js:48218:71
    at new Promise (<anonymous>)
    at biometrics_service_awaiter (/nix/store/n501n5zszk113sq0wiyv47cxlqavhqgp-bitwarden-2023.12.0/opt/Bitwarden/resources/app.asar/main.js:48214:12)
    at BiometricsService.deleteBiometricKey (/nix/store/n501n5zszk113sq0wiyv47cxlqavhqgp-bitwarden-2023.12.0/opt/Bitwarden/resources/app.asar/main.js:48308:16)
    at DesktopCredentialStorageListener.<anonymous> (/nix/store/n501n5zszk113sq0wiyv47cxlqavhqgp-bitwarden-2023.12.0/opt/Bitwarden/resources/app.asar/main.js:48517:45)
    at Generator.next (<anonymous>)
    at /nix/store/n501n5zszk113sq0wiyv47cxlqavhqgp-bitwarden-2023.12.0/opt/Bitwarden/resources/app.asar/main.js:48394:71
    at new Promise (<anonymous>)
(node:893169) UnhandledPromiseRejectionWarning: TypeError: Cannot read properties of undefined (reading 'setContextMenu')
    at TrayMain.updateContextMenu (/nix/store/n501n5zszk113sq0wiyv47cxlqavhqgp-bitwarden-2023.12.0/opt/Bitwarden/resources/app.asar/main.js:47357:23)
    at MessagingMain.updateTrayMenu (/nix/store/n501n5zszk113sq0wiyv47cxlqavhqgp-bitwarden-2023.12.0/opt/Bitwarden/resources/app.asar/main.js:46857:28)
    at MessagingMain.onMessage (/nix/store/n501n5zszk113sq0wiyv47cxlqavhqgp-bitwarden-2023.12.0/opt/Bitwarden/resources/app.asar/main.js:46783:22)
    at MessagingMain.<anonymous> (/nix/store/n501n5zszk113sq0wiyv47cxlqavhqgp-bitwarden-2023.12.0/opt/Bitwarden/resources/app.asar/main.js:46774:151)
    at Generator.next (<anonymous>)
    at /nix/store/n501n5zszk113sq0wiyv47cxlqavhqgp-bitwarden-2023.12.0/opt/Bitwarden/resources/app.asar/main.js:46753:71
    at new Promise (<anonymous>)
    at messaging_main_awaiter (/nix/store/n501n5zszk113sq0wiyv47cxlqavhqgp-bitwarden-2023.12.0/opt/Bitwarden/resources/app.asar/main.js:46749:12)
    at IpcMainImpl.<anonymous> (/nix/store/n501n5zszk113sq0wiyv47cxlqavhqgp-bitwarden-2023.12.0/opt/Bitwarden/resources/app.asar/main.js:46774:79)
    at IpcMainImpl.emit (node:events:513:28)
(node:893169) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 22)
```
and when exiting:
```
01:28:25.591 › TypeError: Object has been destroyed
    at WindowMain.<anonymous> (/nix/store/n501n5zszk113sq0wiyv47cxlqavhqgp-bitwarden-2023.12.0/opt/Bitwarden/resources/app.asar/main.js:47777:36)
    at Generator.next (<anonymous>)
    at /nix/store/n501n5zszk113sq0wiyv47cxlqavhqgp-bitwarden-2023.12.0/opt/Bitwarden/resources/app.asar/main.js:47547:71
    at new Promise (<anonymous>)
    at window_main_awaiter (/nix/store/n501n5zszk113sq0wiyv47cxlqavhqgp-bitwarden-2023.12.0/opt/Bitwarden/resources/app.asar/main.js:47543:12)
    at WindowMain.updateWindowState (/nix/store/n501n5zszk113sq0wiyv47cxlqavhqgp-bitwarden-2023.12.0/opt/Bitwarden/resources/app.asar/main.js:47772:16)
    at WindowMain.<anonymous> (/nix/store/n501n5zszk113sq0wiyv47cxlqavhqgp-bitwarden-2023.12.0/opt/Bitwarden/resources/app.asar/main.js:47706:28)
    at Generator.next (<anonymous>)
    at /nix/store/n501n5zszk113sq0wiyv47cxlqavhqgp-bitwarden-2023.12.0/opt/Bitwarden/resources/app.asar/main.js:47547:71
    at new Promise (<anonymous>)
Segmentation fault (core dumped)
```
otherwise LGTM
