From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legcord: add `autoPatchElfHook` for venmic module
Date: Mon, 10 Mar 2025 23:10:39 +0000
Message-ID: <388827.c2712050422@nixpkgs.nixlore.dev>
In-Reply-To: <388827@nixpkgs.nixlore.dev>
References: <388827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388827#issuecomment-2712050422
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nyabinary Can you take a look as see if this fixes the issue you are having? I will convert it to a full PR if it does resolve the problem.

Nope, didn't work, outputs this when I screenshare (in terminal).
```bash
WebRTC Capturer detected, using native window picker.
'loop->recurse > 0' failed at ../src/pipewire/thread-loop.c:425 pw_thread_loop_wait()
trying to import /nix/store/f8x40cl8ghmzb4i6ddgs4n81bifq2dk2-legcord-1.1.0/share/lib/legcord/resources/app.asar/dist/venmic-x64.node
Failed to import Venmic module Error: Cannot find module '/nix/store/f8x40cl8ghmzb4i6ddgs4n81bifq2dk2-legcord-1.1.0/share/lib/legcord/resources/app.asar/dist/venmic-x64.node'
Require stack:
- /nix/store/f8x40cl8ghmzb4i6ddgs4n81bifq2dk2-legcord-1.1.0/share/lib/legcord/resources/app.asar/ts-out/main-Dy_lruhE.js
    at Module._resolveFilename (node:internal/modules/cjs/loader:1232:15)
    at s._resolveFilename (node:electron/js2c/browser_init:2:124485)
    at Module._load (node:internal/modules/cjs/loader:1058:27)
    at c._load (node:electron/js2c/node_init:2:16955)
    at Module.require (node:internal/modules/cjs/loader:1318:19)
    at require (node:internal/modules/helpers:179:18)
    at Qt (file:///nix/store/f8x40cl8ghmzb4i6ddgs4n81bifq2dk2-legcord-1.1.0/share/lib/legcord/resources/app.asar/ts-out/main-Dy_lruhE.js:48:645)
    at G (file:///nix/store/f8x40cl8ghmzb4i6ddgs4n81bifq2dk2-legcord-1.1.0/share/lib/legcord/resources/app.asar/ts-out/main-Dy_lruhE.js:48:891)
    at file:///nix/store/f8x40cl8ghmzb4i6ddgs4n81bifq2dk2-legcord-1.1.0/share/lib/legcord/resources/app.asar/ts-out/main-Dy_lruhE.js:48:1376
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:87415) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/f8x40cl8ghmzb4i6ddgs4n81bifq2dk2-legcord-1.1.0/share/lib/legcord/resources/app.asar/ts-out/main-Dy_lruhE.js'
  ]
}
Obtained Venmic module
```
