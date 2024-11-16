From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deltachat-desktop: 1.46.8 -> 1.48.0
Date: Sat, 16 Nov 2024 05:49:23 +0000
Message-ID: <355575.c2480420144@nixpkgs.nixlore.dev>
In-Reply-To: <355575@nixpkgs.nixlore.dev>
References: <355575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355575#issuecomment-2480420144
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Darwin build fails with
```
  • electron-builder  version=24.13.3 os=23.6.0
  • loaded configuration  file=/private/tmp/nix-build-deltachat-desktop-1.48.0.drv-0/source/packages/target-electron/electron-builder.json5
  • writing effective config  file=dist/builder-effective-config.yaml
  • packaging       platform=darwin arch=arm64 electron=32.2.2 appOutDir=dist/mac-arm64
  • copying Electron  source=/nix/store/6l7mmzg75dfz6hr581b0ygchaiwp6pjw-electron-32.2.2/Applications/Electron.app destination=/private/tmp/nix-build-deltachat-desktop-1.48.0.drv-0/source/packages/target-electron/dist/mac-arm64/Electron.app
  ⨯ open /private/tmp/nix-build-deltachat-desktop-1.48.0.drv-0/source/packages/target-electron/dist/mac-arm64/Electron.app/Contents/Frameworks/Electron Helper (GPU).app/Contents/Info.plist: permission denied  
  ⨯ /private/tmp/nix-build-deltachat-desktop-1.48.0.drv-0/source/node_modules/.pnpm/app-builder-bin@4.0.0/node_modules/app-builder-bin/mac/app-builder_arm64 process failed ERR_ELECTRON_BUILDER_CANNOT_EXECUTE
Exit code:
1  failedTask=build stackTrace=Error: /private/tmp/nix-build-deltachat-desktop-1.48.0.drv-0/source/node_modules/.pnpm/app-builder-bin@4.0.0/node_modules/app-builder-bin/mac/app-builder_arm64 process failed ERR_ELECTRON_BUILDER_CANNOT_EXECUTE
Exit code:
1
    at ChildProcess.<anonymous> (/private/tmp/nix-build-deltachat-desktop-1.48.0.drv-0/source/node_modules/.pnpm/builder-util@24.13.1/node_modules/builder-util/src/util.ts:252:14)
    at Object.onceWrapper (node:events:634:26)
    at ChildProcess.emit (node:events:519:28)
    at maybeClose (node:internal/child_process:1105:16)
    at Process.ChildProcess._handle.onexit (node:internal/child_process:305:5)
/private/tmp/nix-build-deltachat-desktop-1.48.0.drv-0/source/packages/target-electron:
 ERR_PNPM_RECURSIVE_EXEC_FIRST_FAIL  Command failed with exit code 1: electron-builder --config ./electron-builder.json5 --dir -c.electronDist=/nix/store/6l7mmzg75dfz6hr581b0ygchaiwp6pjw-electron-32.2.2/Applications -c.electronVersion=32.2.2
```
Since I don't want to invest too much time into that I'll probably just mark it broken.
