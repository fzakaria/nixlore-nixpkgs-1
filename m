From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Linux, x86_64] Deno crashes when using npm package (libstdc++.so.6: cannot open shared object file)
Date: Tue, 21 Jan 2025 22:11:54 +0000
Message-ID: <328668.c2605844698@nixpkgs.nixlore.dev>
In-Reply-To: <328668@nixpkgs.nixlore.dev>
References: <328668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328668#issuecomment-2605844698
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a very similar error in Electron's console running Joplin Desktop dev mode w/ `ELECTRON_OVERRIDE_DIST_PATH=$(dirname $(which electron)) yarn start`:
```
Uncaught Error: libstdc++.so.6: cannot open shared object file: No such file or directory
    at process.func [as dlopen] (node:electron/js2c/node_init:2:2559)
    at Module._extensions..node (node:internal/modules/cjs/loader:1602:18)
    at Object.func [as .node] (node:electron/js2c/node_init:2:2559)
    at Module.load (node:internal/modules/cjs/loader:1295:32)
    at Module._load (node:internal/modules/cjs/loader:1111:12)
    at c._load (node:electron/js2c/node_init:2:16955)
    at s._load (node:electron/js2c/renderer_init:2:30981)
    at Module.require (node:internal/modules/cjs/loader:1318:19)
    at require (node:internal/modules/helpers:179:18)
    at Object.<anonymous> (/home/deftdawg/source/joplin/packages/app-desktop/node_modules/sqlite3/lib/sqlite3-binding.js:4:17)
```
Thanks to @06kellyjac suggestion of `steam-run`, I was able to workaround it:
```
ELECTRON_OVERRIDE_DIST_PATH=$(dirname $(which electron)) steam-run yarn start
```
**EDIT:** the culprit in my case seems to be this file:
```
 ldd /home/deftdawg/source/joplin/packages/app-desktop/node_modules/sqlite3/lib/binding/napi-v6-linux-glibc-x64/node_sqlite3.node
        linux-vdso.so.1 (0x00007f4e720fc000)
        libstdc++.so.6 => not found
        libm.so.6 => /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libm.so.6 (0x00007f4e71e27000)
        libgcc_s.so.1 => /nix/store/sdhmm56jv7r449hf7f57cl3pvnsy3cbg-xgcc-12.3.0-libgcc/lib/libgcc_s.so.1 (0x00007f4e71e06000)
        libpthread.so.0 => /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libpthread.so.0 (0x00007f4e71e01000)
        libc.so.6 => /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6 (0x00007f4e71c19000)
        /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib64/ld-linux-x86-64.so.2 (0x00007f4e720fe000)
```
