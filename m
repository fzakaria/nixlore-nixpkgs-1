From: "goyalyashpal" <goyalyashpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: eclipse theia
Date: Sun, 06 Jul 2025 22:58:45 +0000
Message-ID: <323316.c3042963053@nixpkgs.nixlore.dev>
In-Reply-To: <323316@nixpkgs.nixlore.dev>
References: <323316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323316#issuecomment-3042963053
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hello all!
i need your help.  i had made solid progress solving every error in the way, the result being most foundational things are configured & passing.

but on this particular error, i can't proceed even an inch forward.  i am trying for 7 days, but no progress.  so please bring your expertise, or ask your friend and share insights on how to proceed on this.

the detailing on the error as the excerpt from the [pr](https://github.com/NixOS/nixpkgs/issues/323316#event-2691509021) is attached below.

[Electron_package_guidelines]: https://wiki.archlinux.org/title/Electron_package_guidelines "Electron package guidelines - ArchWiki"
[code.sh]: https://gitlab.archlinux.org/archlinux/packaging/packages/code/-/blob/main/code.sh?ref_type=heads "code.sh · main · Arch Linux / Packaging / Packages / code · GitLab"

[PKGBUILD]: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=theia-electron "PKGBUILD - aur.git - AUR Package Repositories"
[make-package-json.sh]: https://gitlab.com/ccorn/theia-packaging-tools/-/blob/9d62c805f48a53b9bd7aafc2304fbb6c1fea8a21/make-package-json.sh "make-package-json.sh · 9d62c805f48a53b9bd7aafc2304fbb6c1fea8a21 · Christian Cornelssen / theia-packaging-tools · GitLab"

i even tried looking archlinux guides, and the `package()` in PKGBUILD files, but it was scatttered too much, so couldn't figure out which parts would be relevant to this error.
* archlinux's [Electron_package_guidelines] and the [code.sh] file it refers to.
* theia-platform's [PKGBUILD] file, and the custom [make-package-json.sh] file it uses

-----
But I can't figure out how to provide module `../lib/backend/electron-main.js` for running `./theia-ide-electron-app`.

**Detailed error log**
```console
$ $out/lib/theia-ide/theia-ide-electron-app
A JavaScript error occurred in the main process
Uncaught Exception:
Error: Cannot find module '../lib/backend/electron-main.js'
Require stack:
- ..../nixpkgs/pkgs/by-name/th/theia-ide/outputs/out/lib/theia-ide/resources/app/scripts/theia-electron-main.js
-
    at Module._resolveFilename (node:internal/modules/cjs/loader:1232:15)
    at s._resolveFilename (node:electron/js2c/browser_init:2:129200)
    at Module._load (node:internal/modules/cjs/loader:1062:27)
    at c._load (node:electron/js2c/node_init:2:17950)
    at TracingChannel.traceSync (node:diagnostics_channel:322:14)
    at wrapModuleLoad (node:internal/modules/cjs/loader:227:24)
    at Module.require (node:internal/modules/cjs/loader:1318:12)
    at require (node:internal/modules/helpers:136:16)
    at Object.<anonymous> (..../nixpkgs/pkgs/by-name/th/theia-ide/outputs/out/lib/theia-ide/resources/app/scripts/theia-electron-main.js:11:1)
    at Module._compile (node:internal/modules/cjs/loader:1562:14)

```
The worst thing is, no web search is returning any related results either:
* why is there no lib directory in after doing electron build
* how to run a non asar artifact with electron
* how to run output of electron-builder lib/main.js
* ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
* Cannot find module '../lib/backend/electron-main.js'
