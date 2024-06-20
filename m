From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: add darwin support
Date: Thu, 20 Jun 2024 18:21:12 +0000
Message-ID: <313973.c2181280204@nixpkgs.nixlore.dev>
In-Reply-To: <313973@nixpkgs.nixlore.dev>
References: <313973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313973#issuecomment-2181280204
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't build it with `nix-build --check -A teams-for-linux` or `nix-build --check -A teams-for-linux`

Log (`nix-build -A teams-for-linux`):
```console
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
yarn run v1.22.22
$ /private/tmp/nix-build-teams-for-linux-1.4.27.drv-0/source/node_modules/.bin/electron-builder --dir --macos --arm64 -c.electronDist=electron-dist -c.electronVersion=29.4.0
  • electron-builder  version=24.13.3 os=23.5.0
  • loaded configuration  file=package.json ("build" field)
  • writing effective config  file=dist/builder-effective-config.yaml
  • packaging       platform=darwin arch=arm64 electron=29.4.0 appOutDir=dist/mac-arm64
  • copying Electron  source=/private/tmp/nix-build-teams-for-linux-1.4.27.drv-0/source/electron-dist/Electron.app destination=/private/tmp/nix-build-teams-for-linux-1.4.27.drv-0/source/dist/mac-arm64/Electron.app
  ⨯ spawn EPERM     failedTask=build stackTrace=Error: spawn EPERM
    at ChildProcess.spawn (node:internal/child_process:421:11)
    at spawn (node:child_process:761:9)
    at execFile (node:child_process:351:17)
    at /private/tmp/nix-build-teams-for-linux-1.4.27.drv-0/source/node_modules/builder-util/src/util.ts:96:13
    at new Promise (<anonymous>)
    at exec (/private/tmp/nix-build-teams-for-linux-1.4.27.drv-0/source/node_modules/builder-util/src/util.ts:95:10)
    at getValidIdentities (/private/tmp/nix-build-teams-for-linux-1.4.27.drv-0/source/node_modules/app-builder-lib/src/codeSign/macCodeSign.ts:240:11)
    at _findIdentity (/private/tmp/nix-build-teams-for-linux-1.4.27.drv-0/source/node_modules/app-builder-lib/src/codeSign/macCodeSign.ts:275:23)
    at findIdentity (/private/tmp/nix-build-teams-for-linux-1.4.27.drv-0/source/node_modules/app-builder-lib/src/codeSign/macCodeSign.ts:329:14)
    at MacPackager.sign (/private/tmp/nix-build-teams-for-linux-1.4.27.drv-0/source/node_modules/app-builder-lib/src/macPackager.ts:229:36)
    at /private/tmp/nix-build-teams-for-linux-1.4.27.drv-0/source/node_modules/app-builder-lib/src/macPackager.ts:480:11
From previous event:
    at processImmediate (node:internal/timers:478:21)
From previous event:
    at readDirectoryAndSign (/private/tmp/nix-build-teams-for-linux-1.4.27.drv-0/source/node_modules/app-builder-lib/src/macPackager.ts:478:29)
    at MacPackager.signApp (/private/tmp/nix-build-teams-for-linux-1.4.27.drv-0/source/node_modules/app-builder-lib/src/macPackager.ts:488:11)
    at MacPackager.doSignAfterPack (/private/tmp/nix-build-teams-for-linux-1.4.27.drv-0/source/node_modules/app-builder-lib/src/platformPackager.ts:336:21)
    at MacPackager.doPack (/private/tmp/nix-build-teams-for-linux-1.4.27.drv-0/source/node_modules/app-builder-lib/src/platformPackager.ts:321:7)
    at MacPackager.pack (/private/tmp/nix-build-teams-for-linux-1.4.27.drv-0/source/node_modules/app-builder-lib/src/macPackager.ts:198:9)
    at Packager.doBuild (/private/tmp/nix-build-teams-for-linux-1.4.27.drv-0/source/node_modules/app-builder-lib/src/packager.ts:445:9)
    at executeFinally (/private/tmp/nix-build-teams-for-linux-1.4.27.drv-0/source/node_modules/builder-util/src/promise.ts:12:14)
    at Packager._build (/private/tmp/nix-build-teams-for-linux-1.4.27.drv-0/source/node_modules/app-builder-lib/src/packager.ts:379:31)
    at Packager.build (/private/tmp/nix-build-teams-for-linux-1.4.27.drv-0/source/node_modules/app-builder-lib/src/packager.ts:340:12)
    at executeFinally (/private/tmp/nix-build-teams-for-linux-1.4.27.drv-0/source/node_modules/builder-util/src/promise.ts:12:14)
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
```
Waiting for `nixpkgs-review` results
