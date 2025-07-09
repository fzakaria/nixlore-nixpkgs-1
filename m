From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uhk-agent: fails to launch with NIXOS_OZONE_WL (wayland arguments)
Date: Wed, 09 Jul 2025 01:03:58 +0000
Message-ID: <423634.c3050707653@nixpkgs.nixlore.dev>
In-Reply-To: <423634@nixpkgs.nixlore.dev>
References: <423634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423634#issuecomment-3050707653
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes:


```
☸ admin@scr1-cluster-0 (monitoring) in snowflake on  main [!+]
❯ set -e NIXOS_OZONE_WL

☸ admin@scr1-cluster-0 (monitoring) in snowflake on  main [!+]
❯ uhk-agent
21:02:47.009 › [Electron Main] command line arguments {}
21:02:47.012 › [Electron Main] init services.
21:02:47.012 › [Electron Main] packagesDir: /nix/store/qab8nh03rms5pp7drdzvq4nkbqh5nm97-uhk-agent-7.0.1/opt/uhk-agent
21:02:47.055 › [Electron Main] Create new window.
21:02:47.056 › [WindowState] load settings
21:02:47.056 › [WindowState] loaded settings null
21:02:47.056 › [WindowState]save state not exists, use default
21:02:47.056 › [SmartMacroService] starting...
21:02:47.057 › [SmartMacroCopy] start
21:02:47.089 › [SmartMacroCopy] copy {
  destination: '/home/anthony/.config/uhk-agent/smart-macro-docs/UltimateHackingKeyboard/firmware/v14.0.1',
  smartMacroDocFirmwarePath: '/nix/store/qab8nh03rms5pp7drdzvq4nkbqh5nm97-uhk-agent-7.0.1/opt/uhk-agent/packages/firmware/doc'
}
21:02:47.091 › [SmartMacroService] can't be started on undefined Error: EACCES: permission denied, unlink '/home/anthony/.config/uhk-agent/smart-macro-docs/UltimateHackingKeyboard/firmware/v14.0.1/agent-macro-variable-slider.mp4'
    at async unlink (node:internal/fs/promises:1059:10)
    at async mayCopyFile (node:internal/fs/cp/cp:246:5)
    at async copyDir (node:internal/fs/cp/cp:320:19)
    at async Ts (/nix/store/qab8nh03rms5pp7drdzvq4nkbqh5nm97-uhk-agent-7.0.1/opt/uhk-agent/app.asar.unpacked/electron-main.js:5:237536)
    at async Object.start (/nix/store/qab8nh03rms5pp7drdzvq4nkbqh5nm97-uhk-agent-7.0.1/opt/uhk-agent/app.asar.unpacked/electron-main.js:5:466209)
    at async App.Dh (/nix/store/qab8nh03rms5pp7drdzvq4nkbqh5nm97-uhk-agent-7.0.1/opt/uhk-agent/app.asar.unpacked/electron-main.js:5:471300)
(node:54135) UnhandledPromiseRejectionWarning: Error: EACCES: permission denied, unlink '/home/anthony/.config/uhk-agent/smart-macro-docs/UltimateHackingKeyboard/firmware/v14.0.1/agent-macro-variable-slider.mp4'
    at async unlink (node:internal/fs/promises:1059:10)
    at async mayCopyFile (node:internal/fs/cp/cp:246:5)
    at async copyDir (node:internal/fs/cp/cp:320:19)
    at async Ts (/nix/store/qab8nh03rms5pp7drdzvq4nkbqh5nm97-uhk-agent-7.0.1/opt/uhk-agent/app.asar.unpacked/electron-main.js:5:237536)
    at async Object.start (/nix/store/qab8nh03rms5pp7drdzvq4nkbqh5nm97-uhk-agent-7.0.1/opt/uhk-agent/app.asar.unpacked/electron-main.js:5:466209)
    at async App.Dh (/nix/store/qab8nh03rms5pp7drdzvq4nkbqh5nm97-uhk-agent-7.0.1/opt/uhk-agent/app.asar.unpacked/electron-main.js:5:471300)
(Use `electron --trace-warnings ...` to show where the warning was created)
(node:54135) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 2)    
```

So it seems like the package is generally broken?
