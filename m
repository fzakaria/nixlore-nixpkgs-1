From: "BruceBoterf" <BruceBoterf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq window turns blank after launch
Date: Wed, 01 Nov 2023 20:14:24 +0000
Message-ID: <264531.c1789610871@nixpkgs.nixlore.dev>
In-Reply-To: <264531@nixpkgs.nixlore.dev>
References: <264531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264531#issuecomment-1789610871
X-GitHub-Login: BruceBoterf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No impact, no idea how to do that. I've never encountered that issue, and I have no idea why it would happen. It's a fresh install so it shouldn't have a problem. but I think:
```
rror: The module '/nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/node_modules/better-sqlite3/build/Release/better_sqlite3.node'
was compiled against a different Node.js version using
NODE_MODULE_VERSION 116. This version of Node.js requires
NODE_MODULE_VERSION 114. Please try re-compiling or re-installing
the module (for instance, using `npm rebuild` or `npm install`).: local
```
happens right before:
```
cannot unlink search db: Error: ENOENT: no such file or directory, unlink '/home/mboterf/.config/Logseq/search/local'
    at Object.unlinkSync (node:fs:1780:3)
    at $electron$search$open_db_BANG_$$ (/nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:14505:42)
    at $electron$search$get_or_open_db$$ (/nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:14547:3)
    at $electron$search$upsert_blocks_BANG_$$ (/nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:14577:41)
    at /nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:15475:63
    at $JSCompiler_prototypeAlias$$.$cljs$core$IFn$_invoke$arity$2$ (/nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:9476:178)
    at /nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:16063:76
    at node:electron/js2c/browser_init:2:98044
    at EventEmitter.<anonymous> (node:electron/js2c/browser_init:2:81557)
    at EventEmitter.emit (node:events:513:28)
```
which just repeats dozens of times over and over.. in the app it just says what I posted earlier:
Search index error, please manually delete “/home/mboterf/.config/Logseq/search/local”:
Error: ENOENT: no such file or directory, unlink '/home/mboterf/.config/Logseq/search/local'

but that file doesn't exist on the system at all

removing the dir does nothing to affect the errors and creating a file with touch doesn't affect the errors.. no change.. same errors.

anyways, thanks in advance. I think trying the recompile with 114 instead of 116 versions of node would produce a different result. Again, I have no idea, just a thought.
