From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: 1.4.10 -> 1.4.11
Date: Thu, 15 Feb 2024 22:33:57 +0000
Message-ID: <288823.c1947448262@nixpkgs.nixlore.dev>
In-Reply-To: <288823@nixpkgs.nixlore.dev>
References: <288823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288823#issuecomment-1947448262
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails on aarch64-darwin for me with this at the end of the log:
```
Running phase: buildPhase
yarn run v1.22.19
$ /private/tmp/nix-build-teams-for-linux-1.4.11.drv-0/source/node_modules/.bin/electron-builder --dir --macos --arm64 -c.electronDist=/nix/store/cnlzmc2h1bnj1m7mw4xmpim0cvgqamci-electron-28.0.0/libexec/electron -c.e>
  • electron-builder  version=24.9.1 os=23.3.0
  • loaded configuration  file=package.json ("build" field)
  • writing effective config  file=dist/builder-effective-config.yaml
  • packaging       platform=darwin arch=arm64 electron=28.0.0 appOutDir=dist/mac-arm64
  • copying Electron  source=/nix/store/cnlzmc2h1bnj1m7mw4xmpim0cvgqamci-electron-28.0.0/libexec/electron/Electron.app destination=/private/tmp/nix-build-teams-for-linux-1.4.11.drv-0/source/dist/mac-arm64/Electron.a>
  ⨯ corrupted Electron dist  failedTask=build stackTrace=Error: corrupted Electron dist
    at createMacApp (/private/tmp/nix-build-teams-for-linux-1.4.11.drv-0/source/node_modules/app-builder-lib/src/electron/electronMac.ts:90:11)
    at beforeCopyExtraFiles (/private/tmp/nix-build-teams-for-linux-1.4.11.drv-0/source/node_modules/app-builder-lib/src/electron/ElectronFramework.ts:82:5)
    at MacPackager.doPack (/private/tmp/nix-build-teams-for-linux-1.4.11.drv-0/source/node_modules/app-builder-lib/src/platformPackager.ts:288:7)
    at MacPackager.pack (/private/tmp/nix-build-teams-for-linux-1.4.11.drv-0/source/node_modules/app-builder-lib/src/macPackager.ts:188:9)
    at Packager.doBuild (/private/tmp/nix-build-teams-for-linux-1.4.11.drv-0/source/node_modules/app-builder-lib/src/packager.ts:442:9)
    at executeFinally (/private/tmp/nix-build-teams-for-linux-1.4.11.drv-0/source/node_modules/builder-util/src/promise.ts:12:14)
    at Packager._build (/private/tmp/nix-build-teams-for-linux-1.4.11.drv-0/source/node_modules/app-builder-lib/src/packager.ts:376:31)
    at Packager.build (/private/tmp/nix-build-teams-for-linux-1.4.11.drv-0/source/node_modules/app-builder-lib/src/packager.ts:337:12)
    at executeFinally (/private/tmp/nix-build-teams-for-linux-1.4.11.drv-0/source/node_modules/builder-util/src/promise.ts:12:14)
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
```

Result of `nix-info -m`:
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.3.0, macOS 14.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
