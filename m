From: "themaxhero" <themaxhero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voicevox-linux-cpu: init at 0.15.2
Date: Fri, 09 Feb 2024 02:36:13 +0000
Message-ID: <287354.c1935250469@nixpkgs.nixlore.dev>
In-Reply-To: <287354@nixpkgs.nixlore.dev>
References: <287354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287354#issuecomment-1935250469
X-GitHub-Login: themaxhero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Progress: Currently I'm blocked because electron-builder is trying to download electron during the build even though I've set the environment variables.
```
voicevox-linux-cpu>   • electron-builder  version=24.6.4 os=6.1.76
voicevox-linux-cpu>   • loaded configuration  file=/build/source/electron-builder.config.js
voicevox-linux-cpu>   • description is missed in the package.json  appPackageFile=/build/source/package.json
voicevox-linux-cpu>   • writing effective config  file=dist_electron/builder-effective-config.yaml
voicevox-linux-cpu>   • packaging       platform=linux arch=x64 electron=27.0.3 appOutDir=dist_electron/linux-unpacked
voicevox-linux-cpu>   ⨯ Get "https://github.com/electron/electron/releases/download/v27.0.3/electron-v27.0.3-linux-x64.zip": dial tcp: lookup github.com on [::1]:53: read udp [::1]:53975->[::1]:53: read: connection refused
voicevox-linux-cpu> github.com/develar/app-builder/pkg/download.(*Downloader).follow.func1
voicevox-linux-cpu>     /Volumes/data/Documents/app-builder/pkg/download/downloader.go:206
voicevox-linux-cpu> github.com/develar/app-builder/pkg/download.(*Downloader).follow
voicevox-linux-cpu>     /Volumes/data/Documents/app-builder/pkg/download/downloader.go:234
voicevox-linux-cpu> github.com/develar/app-builder/pkg/download.(*Downloader).DownloadNoRetry
voicevox-linux-cpu>     /Volumes/data/Documents/app-builder/pkg/download/downloader.go:128
voicevox-linux-cpu> github.com/develar/app-builder/pkg/download.(*Downloader).Download
voicevox-linux-cpu>     /Volumes/data/Documents/app-builder/pkg/download/downloader.go:112
voicevox-linux-cpu> github.com/develar/app-builder/pkg/electron.(*ElectronDownloader).doDownload
voicevox-linux-cpu>     /Volumes/data/Documents/app-builder/pkg/electron/electronDownloader.go:192
voicevox-linux-cpu> github.com/develar/app-builder/pkg/electron.(*ElectronDownloader).Download
voicevox-linux-cpu>     /Volumes/data/Documents/app-builder/pkg/electron/electronDownloader.go:177
voicevox-linux-cpu> github.com/develar/app-builder/pkg/electron.downloadElectron.func1.1
voicevox-linux-cpu>     /Volumes/data/Documents/app-builder/pkg/electron/electronDownloader.go:73
voicevox-linux-cpu> github.com/develar/app-builder/pkg/util.MapAsyncConcurrency.func2
voicevox-linux-cpu>     /Volumes/data/Documents/app-builder/pkg/util/async.go:68
voicevox-linux-cpu> runtime.goexit
voicevox-linux-cpu>     /usr/local/Cellar/go/1.17/libexec/src/runtime/asm_amd64.s:1581
voicevox-linux-cpu>   ⨯ /build/source/node_modules/app-builder-bin/linux/x64/app-builder process failed ERR_ELECTRON_BUILDER_CANNOT_EXECUTE
voicevox-linux-cpu> Exit code:
voicevox-linux-cpu> 1  failedTask=build stackTrace=Error: /build/source/node_modules/app-builder-bin/linux/x64/app-builder process failed ERR_ELECTRON_BUILDER_CANNOT_EXECUTE
voicevox-linux-cpu> Exit code:
voicevox-linux-cpu> 1
voicevox-linux-cpu>     at ChildProcess.<anonymous> (/build/source/node_modules/builder-util/src/util.ts:250:14)
voicevox-linux-cpu>     at Object.onceWrapper (node:events:632:26)
voicevox-linux-cpu>     at ChildProcess.emit (node:events:517:28)
voicevox-linux-cpu>     at maybeClose (node:internal/child_process:1098:16)
voicevox-linux-cpu>     at Process.ChildProcess._handle.onexit (node:internal/child_process:303:5)
voicevox-linux-cpu> ERROR: `npm build` failed
voicevox-linux-cpu> Here are a few things you can try, depending on the error:
voicevox-linux-cpu> 1. Make sure your build script (electron:build_dir) exists
voicevox-linux-cpu>   If there is none, set `dontNpmBuild = true`.
voicevox-linux-cpu> 2. If the error being thrown is something similar to "error:0308010C:digital envelope routines::unsupported", add `NODE_OPTIONS = "--openssl-legacy-provider"` to your derivation
voicevox-linux-cpu>   See https://github.com/webpack/webpack/issues/14532 for more information.
error: builder for '/nix/store/qgjzd2gl2z243nmag8r1cp2l86fxj1kp-voicevox-linux-cpu-0.15.2.drv' failed with exit code 1;
       last 10 log lines:
       >     at Process.ChildProcess._handle.onexit (node:internal/child_process:303:5)
       >
       > ERROR: `npm build` failed
       >
       > Here are a few things you can try, depending on the error:
       > 1. Make sure your build script (electron:build_dir) exists
       >   If there is none, set `dontNpmBuild = true`.
       > 2. If the error being thrown is something similar to "error:0308010C:digital envelope routines::unsupported", add `NODE_OPTIONS = "--openssl-legacy-provider"` to your derivation
       >   See https://github.com/webpack/webpack/issues/14532 for more information.
       >
       For full logs, run 'nix log /nix/store/qgjzd2gl2z243nmag8r1cp2l86fxj1kp-voicevox-linux-cpu-0.15.2.drv'.
```
