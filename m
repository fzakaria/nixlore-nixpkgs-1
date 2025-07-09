From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uhk-agent: fails to launch with NIXOS_OZONE_WL (wayland arguments)
Date: Wed, 09 Jul 2025 00:04:52 +0000
Message-ID: <423634.c3050626787@nixpkgs.nixlore.dev>
In-Reply-To: <423634@nixpkgs.nixlore.dev>
References: <423634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423634#issuecomment-3050626787
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On sway, this is what I see when trying to launch with `NIXOS_OZONE_WL=1`

```logs
~/projects/nixpkgs NIXOS_OZONE_WL=1 ./result/bin/uhk-agent
01:59:54.999 › [Electron Main] command line arguments {
  _unknown: [
    '--ozone-platform-hint=auto',
    '--enable-features=WaylandWindowDecorations',
    '--enable-wayland-ime=true'
  ]
}
01:59:55.003 › [Electron Main] init services.
01:59:55.003 › [Electron Main] packagesDir: /nix/store/qab8nh03rms5pp7drdzvq4nkbqh5nm97-uhk-agent-7.0.1/opt/uhk-agent
01:59:55.101 › [Electron Main] Create new window.
01:59:55.102 › [WindowState] load settings
01:59:55.102 › [WindowState] loaded settings null
01:59:55.102 › [WindowState]save state not exists, use default
01:59:55.103 › [SmartMacroService] starting...
01:59:55.103 › [SmartMacroCopy] start
01:59:55.165 › [SmartMacroCopy] copy {
  destination: '/home/toma/.config/uhk-agent/smart-macro-docs/UltimateHackingKeyboard/firmware/v14.0.1',
  smartMacroDocFirmwarePath: '/nix/store/qab8nh03rms5pp7drdzvq4nkbqh5nm97-uhk-agent-7.0.1/opt/uhk-agent/packages/firmware/doc'
}
01:59:55.169 › [SmartMacroService] can't be started on undefined Error: EACCES: permission denied, unlink '/home/toma/.config/uhk-agent/smart-macro-docs/UltimateHackingKeyboard/firmware/v14.0.1/module-speed-diagram.svg'
    at async unlink (node:internal/fs/promises:1059:10)
    at async mayCopyFile (node:internal/fs/cp/cp:246:5)
    at async copyDir (node:internal/fs/cp/cp:320:19)
    at async Ts (/nix/store/qab8nh03rms5pp7drdzvq4nkbqh5nm97-uhk-agent-7.0.1/opt/uhk-agent/app.asar.unpacked/electron-main.js:5:237536)
    at async Object.start (/nix/store/qab8nh03rms5pp7drdzvq4nkbqh5nm97-uhk-agent-7.0.1/opt/uhk-agent/app.asar.unpacked/electron-main.js:5:466209)
    at async App.Dh (/nix/store/qab8nh03rms5pp7drdzvq4nkbqh5nm97-uhk-agent-7.0.1/opt/uhk-agent/app.asar.unpacked/electron-main.js:5:471300)
(node:198050) UnhandledPromiseRejectionWarning: Error: EACCES: permission denied, unlink '/home/toma/.config/uhk-agent/smart-macro-docs/UltimateHackingKeyboard/firmware/v14.0.1/module-speed-diagram.svg'
    at async unlink (node:internal/fs/promises:1059:10)
    at async mayCopyFile (node:internal/fs/cp/cp:246:5)
    at async copyDir (node:internal/fs/cp/cp:320:19)
    at async Ts (/nix/store/qab8nh03rms5pp7drdzvq4nkbqh5nm97-uhk-agent-7.0.1/opt/uhk-agent/app.asar.unpacked/electron-main.js:5:237536)
    at async Object.start (/nix/store/qab8nh03rms5pp7drdzvq4nkbqh5nm97-uhk-agent-7.0.1/opt/uhk-agent/app.asar.unpacked/electron-main.js:5:466209)
    at async App.Dh (/nix/store/qab8nh03rms5pp7drdzvq4nkbqh5nm97-uhk-agent-7.0.1/opt/uhk-agent/app.asar.unpacked/electron-main.js:5:471300)
(Use `electron --trace-warnings ...` to show where the warning was created)
(node:198050) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 2)
```

This is what I see without it:
```logs
~/projects/nixpkgs $ ./result/bin/uhk-agent
02:01:22.867 › [Electron Main] command line arguments {}
02:01:22.871 › [Electron Main] init services.
02:01:22.872 › [Electron Main] packagesDir: /nix/store/qab8nh03rms5pp7drdzvq4nkbqh5nm97-uhk-agent-7.0.1/opt/uhk-agent
02:01:22.961 › [Electron Main] Create new window.
02:01:22.961 › [WindowState] load settings
02:01:22.962 › [WindowState] loaded settings null
02:01:22.962 › [WindowState]save state not exists, use default
02:01:22.963 › [SmartMacroService] starting...
02:01:22.963 › [SmartMacroCopy] start
02:01:23.024 › [SmartMacroCopy] copy {
  destination: '/home/toma/.config/uhk-agent/smart-macro-docs/UltimateHackingKeyboard/firmware/v14.0.1',
  smartMacroDocFirmwarePath: '/nix/store/qab8nh03rms5pp7drdzvq4nkbqh5nm97-uhk-agent-7.0.1/opt/uhk-agent/packages/firmware/doc'
}
02:01:23.029 › [SmartMacroService] can't be started on undefined Error: EACCES: permission denied, unlink '/home/toma/.config/uhk-agent/smart-macro-docs/UltimateHackingKeyboard/firmware/v14.0.1/module-speed-diagram.svg'
    at async unlink (node:internal/fs/promises:1059:10)
    at async mayCopyFile (node:internal/fs/cp/cp:246:5)
    at async copyDir (node:internal/fs/cp/cp:320:19)
    at async Ts (/nix/store/qab8nh03rms5pp7drdzvq4nkbqh5nm97-uhk-agent-7.0.1/opt/uhk-agent/app.asar.unpacked/electron-main.js:5:237536)
    at async Object.start (/nix/store/qab8nh03rms5pp7drdzvq4nkbqh5nm97-uhk-agent-7.0.1/opt/uhk-agent/app.asar.unpacked/electron-main.js:5:466209)
    at async App.Dh (/nix/store/qab8nh03rms5pp7drdzvq4nkbqh5nm97-uhk-agent-7.0.1/opt/uhk-agent/app.asar.unpacked/electron-main.js:5:471300)
(node:198190) UnhandledPromiseRejectionWarning: Error: EACCES: permission denied, unlink '/home/toma/.config/uhk-agent/smart-macro-docs/UltimateHackingKeyboard/firmware/v14.0.1/module-speed-diagram.svg'
    at async unlink (node:internal/fs/promises:1059:10)
    at async mayCopyFile (node:internal/fs/cp/cp:246:5)
    at async copyDir (node:internal/fs/cp/cp:320:19)
    at async Ts (/nix/store/qab8nh03rms5pp7drdzvq4nkbqh5nm97-uhk-agent-7.0.1/opt/uhk-agent/app.asar.unpacked/electron-main.js:5:237536)
    at async Object.start (/nix/store/qab8nh03rms5pp7drdzvq4nkbqh5nm97-uhk-agent-7.0.1/opt/uhk-agent/app.asar.unpacked/electron-main.js:5:466209)
    at async App.Dh (/nix/store/qab8nh03rms5pp7drdzvq4nkbqh5nm97-uhk-agent-7.0.1/opt/uhk-agent/app.asar.unpacked/electron-main.js:5:471300)
(Use `electron --trace-warnings ...` to show where the warning was created)
(node:198190) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 2)
```

---

So, for me the app doesn't launch either way.

@anthr76 Does it launch correctly if you don't have `NIXOS_OZONE_WL` enabled?
