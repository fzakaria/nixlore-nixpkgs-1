From: "Michael-J-Ward" <Michael-J-Ward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cursor: MODULE_NOT_FOUND error
Date: Tue, 24 Sep 2024 20:55:50 +0000
Message-ID: <343229.c2372370946@nixpkgs.nixlore.dev>
In-Reply-To: <343229@nixpkgs.nixlore.dev>
References: <343229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343229#issuecomment-2372370946
X-GitHub-Login: Michael-J-Ward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v0.41.1 does not appear to fix the problem.

```console
@todesktop/runtime: skipping autoUpdater initialization because application is not in AppImage.
Warning: 'update' is not in the list of known options, but still passed to Electron/Chromium.
[main 2024-09-24T20:52:39.774Z] update#setState disabled
[main 2024-09-24T20:52:39.775Z] update#ctor - updates are disabled as there is no update URL
Error: Cannot find module './build/Debug/keymapping'
Require stack:
- /nix/store/kplycmipn4fc9f48jhylmadxdnl18jr0-cursor-0.41.1-extracted/resources/app/node_modules.asar/native-keymap/index.js
- /nix/store/kplycmipn4fc9f48jhylmadxdnl18jr0-cursor-0.41.1-extracted/resources/app/out/main.js
- 
    at Module._resolveFilename (node:internal/modules/cjs/loader:1055:15)
    at s._resolveFilename (node:electron/js2c/browser_init:2:115690)
    at Module._load (node:internal/modules/cjs/loader:908:27)
    at c._load (node:electron/js2c/node_init:2:13672)
    at Module.require (node:internal/modules/cjs/loader:1122:19)
    at R (/nix/store/kplycmipn4fc9f48jhylmadxdnl18jr0-cursor-0.41.1-extracted/resources/app/out/main.js:5:647)
    at NativeBinding._init (/nix/store/kplycmipn4fc9f48jhylmadxdnl18jr0-cursor-0.41.1-extracted/resources/app/node_modules.asar/native-keymap/index.js:19:24)
    at NativeBinding.getKeyMap (/nix/store/kplycmipn4fc9f48jhylmadxdnl18jr0-cursor-0.41.1-extracted/resources/app/node_modules.asar/native-keymap/index.js:24:10)
    at exports.getKeyMap (/nix/store/kplycmipn4fc9f48jhylmadxdnl18jr0-cursor-0.41.1-extracted/resources/app/node_modules.asar/native-keymap/index.js:63:18)
    at b (/nix/store/kplycmipn4fc9f48jhylmadxdnl18jr0-cursor-0.41.1-extracted/resources/app/out/vs/code/electron-main/main.js:116:27178)
    at I.g (/nix/store/kplycmipn4fc9f48jhylmadxdnl18jr0-cursor-0.41.1-extracted/resources/app/out/vs/code/electron-main/main.js:116:26976) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/kplycmipn4fc9f48jhylmadxdnl18jr0-cursor-0.41.1-extracted/resources/app/node_modules.asar/native-keymap/index.js',
    '/nix/store/kplycmipn4fc9f48jhylmadxdnl18jr0-cursor-0.41.1-extracted/resources/app/out/main.js',
    undefined
  ]
}
TypeError: Cannot read properties of null (reading 'getCurrentKeyboardLayout')
    at NativeBinding.getCurrentKeyboardLayout (/nix/store/kplycmipn4fc9f48jhylmadxdnl18jr0-cursor-0.41.1-extracted/resources/app/node_modules.asar/native-keymap/index.js:34:29)
    at exports.getCurrentKeyboardLayout (/nix/store/kplycmipn4fc9f48jhylmadxdnl18jr0-cursor-0.41.1-extracted/resources/app/node_modules.asar/native-keymap/index.js:60:18)
    at b (/nix/store/kplycmipn4fc9f48jhylmadxdnl18jr0-cursor-0.41.1-extracted/resources/app/out/vs/code/electron-main/main.js:116:27194)
    at I.g (/nix/store/kplycmipn4fc9f48jhylmadxdnl18jr0-cursor-0.41.1-extracted/resources/app/out/vs/code/electron-main/main.js:116:26976)
TypeError: Cannot read properties of null (reading 'onDidChangeKeyboardLayout')
    at NativeBinding.onDidChangeKeyboardLayout (/nix/store/kplycmipn4fc9f48jhylmadxdnl18jr0-cursor-0.41.1-extracted/resources/app/node_modules.asar/native-keymap/index.js:43:22)
    at exports.onDidChangeKeyboardLayout (/nix/store/kplycmipn4fc9f48jhylmadxdnl18jr0-cursor-0.41.1-extracted/resources/app/node_modules.asar/native-keymap/index.js:66:18)
    at I.g (/nix/store/kplycmipn4fc9f48jhylmadxdnl18jr0-cursor-0.41.1-extracted/resources/app/out/vs/code/electron-main/main.js:116:26989)
[main 2024-09-24T20:52:39.843Z] [storage state.vscdb] error checking size of src.vs.platform.reactivestorage.browser.reactiveStorageServiceImpl.persistentStorage.workspaceUser: Error: Unexpected number of rows - 0
[main 2024-09-24T20:52:39.845Z] [storage state.vscdb] error checking size of workbench.panel.aichat.view.aichat.chatdata: Error: Unexpected number of rows - 0
```

Env Info

```console
❯ nix run nixpkgs#"nix-info" -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.6, NixOS, 24.11 (Vicuna), 24.11.20240921.9357f4f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.7`
 - channels(root): `"nixos-21.11.337834.ca6a296d570"`
 - channels(mike): `""`
 - nixpkgs: `/nix/store/ia1zpg1s63v6b3vin3n7bxxjgcs51s2r-source`

❯ env | grep DESKTOP
DESKTOP_SESSION=plasma
XDG_SESSION_DESKTOP=KDE
XDG_CURRENT_DESKTOP=KDE
NIX_XDG_DESKTOP_PORTAL_DIR=/run/current-system/sw/share/xdg-desktop-portal/portals
```
