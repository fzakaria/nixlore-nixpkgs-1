From: "MoritzR" <MoritzR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: drawio
Date: Wed, 13 Mar 2024 12:41:50 +0000
Message-ID: <292092.c1994306154@nixpkgs.nixlore.dev>
In-Reply-To: <292092@nixpkgs.nixlore.dev>
References: <292092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292092#issuecomment-1994306154
X-GitHub-Login: MoritzR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello, could you please check if the issue is still occurring in the latest version (see #295384 or just run `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 295384`)?

Unfortunately, this fails with the same error:
```
error: builder for '/nix/store/f1rx6232rkhwq29arnakfk2gypbv85x0-drawio-24.0.4.drv' failed with exit code 1;
       last 10 log lines:
       >     at Packager.afterPack (/private/tmp/nix-build-drawio-24.0.4.drv-0/source/node_modules/app-builder-lib/src/packager.ts:546:7)
       >     at MacPackager.doPack (/private/tmp/nix-build-drawio-24.0.4.drv-0/source/node_modules/app-builder-lib/src/platformPackager.ts:312:5)
       >     at MacPackager.pack (/private/tmp/nix-build-drawio-24.0.4.drv-0/source/node_modules/app-builder-lib/src/macPackager.ts:198:9)
       >     at Packager.doBuild (/private/tmp/nix-build-drawio-24.0.4.drv-0/source/node_modules/app-builder-lib/src/packager.ts:445:9)
       >     at executeFinally (/private/tmp/nix-build-drawio-24.0.4.drv-0/source/node_modules/builder-util/src/promise.ts:12:14)
       >     at Packager._build (/private/tmp/nix-build-drawio-24.0.4.drv-0/source/node_modules/app-builder-lib/src/packager.ts:379:31)
       >     at Packager.build (/private/tmp/nix-build-drawio-24.0.4.drv-0/source/node_modules/app-builder-lib/src/packager.ts:340:12)
       >     at executeFinally (/private/tmp/nix-build-drawio-24.0.4.drv-0/source/node_modules/builder-util/src/promise.ts:12:14)
       > error Command failed with exit code 1.
       > info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
       For full logs, run 'nix log /nix/store/f1rx6232rkhwq29arnakfk2gypbv85x0-drawio-24.0.4.drv'.
error: 1 dependencies of derivation '/nix/store/dzzhfk07qdwk4sp17jdigzadbmdccd82-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/295384

6 packages marked as broken and skipped:
pandoc-drawio-filter pandoc-drawio-filter.dist python311Packages.mkdocs-drawio-exporter python311Packages.mkdocs-drawio-exporter.dist python312Packages.mkdocs-drawio-exporter python312Packages.mkdocs-drawio-exporter.dist

1 package failed to build:
drawio
```
Logs:
```
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
yarn run v1.22.22
$ /private/tmp/nix-build-drawio-24.0.4.drv-0/source/node_modules/.bin/electron-builder --dir --config electron-builder-linux-mac.json -c.electronDist=. -c.electronVersion>
  • electron-builder  version=24.13.3 os=23.4.0
  • loaded configuration  file=/private/tmp/nix-build-drawio-24.0.4.drv-0/source/electron-builder-linux-mac.json
  • writing effective config  file=dist/builder-effective-config.yaml
  • skipped dependencies rebuild  reason=npmRebuild is set to false
  • packaging       platform=darwin arch=arm64 electron=28.0.0 appOutDir=dist/mac-arm64
  • copying Electron  source=/private/tmp/nix-build-drawio-24.0.4.drv-0/source/Electron.app destination=/private/tmp/nix-build-drawio-24.0.4.drv-0/source/dist/mac-arm64/E>
Flipping fuses for:  /private/tmp/nix-build-drawio-24.0.4.drv-0/source/dist/mac-arm64/draw.io.app
  ⨯ Cannot read properties of null (reading 'toString')  failedTask=build stackTrace=TypeError: Cannot read properties of null (reading 'toString')
    at flipFuses (/private/tmp/nix-build-drawio-24.0.4.drv-0/source/node_modules/@electron/fuses/src/index.ts:181:35)
    at addElectronFuses (/private/tmp/nix-build-drawio-24.0.4.drv-0/source/build/fuses.js:31:5)
    at module.exports (/private/tmp/nix-build-drawio-24.0.4.drv-0/source/build/fuses.js:50:5)
    at Packager.afterPack (/private/tmp/nix-build-drawio-24.0.4.drv-0/source/node_modules/app-builder-lib/src/packager.ts:546:7)
    at MacPackager.doPack (/private/tmp/nix-build-drawio-24.0.4.drv-0/source/node_modules/app-builder-lib/src/platformPackager.ts:312:5)
    at MacPackager.pack (/private/tmp/nix-build-drawio-24.0.4.drv-0/source/node_modules/app-builder-lib/src/macPackager.ts:198:9)
    at Packager.doBuild (/private/tmp/nix-build-drawio-24.0.4.drv-0/source/node_modules/app-builder-lib/src/packager.ts:445:9)
    at executeFinally (/private/tmp/nix-build-drawio-24.0.4.drv-0/source/node_modules/builder-util/src/promise.ts:12:14)
    at Packager._build (/private/tmp/nix-build-drawio-24.0.4.drv-0/source/node_modules/app-builder-lib/src/packager.ts:379:31)
    at Packager.build (/private/tmp/nix-build-drawio-24.0.4.drv-0/source/node_modules/app-builder-lib/src/packager.ts:340:12)
    at executeFinally (/private/tmp/nix-build-drawio-24.0.4.drv-0/source/node_modules/builder-util/src/promise.ts:12:14)
error Command failed with exit code 1.
```

PS: Thanks for the tip with `nixpkgs-review`
