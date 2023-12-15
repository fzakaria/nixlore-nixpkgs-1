From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: 0.10.1 -> 0.10.3
Date: Fri, 15 Dec 2023 22:37:05 +0000
Message-ID: <274180.c1858571837@nixpkgs.nixlore.dev>
In-Reply-To: <274180@nixpkgs.nixlore.dev>
References: <274180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274180#issuecomment-1858571837
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, this re-opens #245586 for me, this time with NODE_MODULE_VERSION 116 vs. 118:
```
23:34:12.027 › Error: The module '/nix/store/j87nnq8q2b294b87gn3qma2yhn3qkv8r-logseq-0.10.1/share/logseq/resources/app/node_modules/better-sqlite3/build/Release/better_sqlite3.node'
was compiled against a different Node.js version using
NODE_MODULE_VERSION 116. This version of Node.js requires
NODE_MODULE_VERSION 118. Please try re-compiling or re-installing
the module (for instance, using `npm rebuild` or `npm install`).: logseq_local_/home/spiollinux/Seafile/clientsync/notes/Logseq
23:34:12.028 › cannot unlink search db: Error: ENOENT: no such file or directory, unlink '/home/spiollinux/.config/Logseq/search/logseq_local__home_spiollinux_Seafile_clientsync_notes_Logseq'
    at Object.unlinkSync (node:fs:1883:3)
    at $electron$search$open_db_BANG_$$ (/nix/store/j87nnq8q2b294b87gn3qma2yhn3qkv8r-logseq-0.10.1/share/logseq/resources/app/electron.js:14510:42)
    at $electron$search$get_or_open_db$$ (/nix/store/j87nnq8q2b294b87gn3qma2yhn3qkv8r-logseq-0.10.1/share/logseq/resources/app/electron.js:14552:3)
    at $electron$search$upsert_blocks_BANG_$$ (/nix/store/j87nnq8q2b294b87gn3qma2yhn3qkv8r-logseq-0.10.1/share/logseq/resources/app/electron.js:14582:41)
    at /nix/store/j87nnq8q2b294b87gn3qma2yhn3qkv8r-logseq-0.10.1/share/logseq/resources/app/electron.js:15488:63
    at $JSCompiler_prototypeAlias$$.$cljs$core$IFn$_invoke$arity$2$ (/nix/store/j87nnq8q2b294b87gn3qma2yhn3qkv8r-logseq-0.10.1/share/logseq/resources/app/electron.js:9476:178)
    at /nix/store/j87nnq8q2b294b87gn3qma2yhn3qkv8r-logseq-0.10.1/share/logseq/resources/app/electron.js:16076:76
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:88656)
    at WebContents.emit (node:events:514:28)
23:34:12.634 › Error: The module '/nix/store/j87nnq8q2b294b87gn3qma2yhn3qkv8r-logseq-0.10.1/share/logseq/resources/app/node_modules/better-sqlite3/build/Release/better_sqlite3.node'
was compiled against a different Node.js version using
NODE_MODULE_VERSION 116. This version of Node.js requires
NODE_MODULE_VERSION 118. Please try re-compiling or re-installing
the module (for instance, using `npm rebuild` or `npm install`).: logseq_local_/home/spiollinux/Seafile/clientsync/notes/Logseq
23:34:12.635 › cannot unlink search db: Error: ENOENT: no such file or directory, unlink '/home/spiollinux/.config/Logseq/search/logseq_local__home_spiollinux_Seafile_clientsync_notes_Logseq'
    at Object.unlinkSync (node:fs:1883:3)
    at $electron$search$open_db_BANG_$$ (/nix/store/j87nnq8q2b294b87gn3qma2yhn3qkv8r-logseq-0.10.1/share/logseq/resources/app/electron.js:14510:42)
    at $electron$search$get_or_open_db$$ (/nix/store/j87nnq8q2b294b87gn3qma2yhn3qkv8r-logseq-0.10.1/share/logseq/resources/app/electron.js:14552:3)
    at $electron$search$upsert_pages_BANG_$$ (/nix/store/j87nnq8q2b294b87gn3qma2yhn3qkv8r-logseq-0.10.1/share/logseq/resources/app/electron.js:14556:41)
    at /nix/store/j87nnq8q2b294b87gn3qma2yhn3qkv8r-logseq-0.10.1/share/logseq/resources/app/electron.js:15501:62
    at $JSCompiler_prototypeAlias$$.$cljs$core$IFn$_invoke$arity$2$ (/nix/store/j87nnq8q2b294b87gn3qma2yhn3qkv8r-logseq-0.10.1/share/logseq/resources/app/electron.js:9476:178)
    at /nix/store/j87nnq8q2b294b87gn3qma2yhn3qkv8r-logseq-0.10.1/share/logseq/resources/app/electron.js:16076:76
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:88656)
    at WebContents.emit (node:events:514:28)
Warning: vkCreateInstance: Found no drivers!
Warning: vkCreateInstance failed with VK_ERROR_INCOMPATIBLE_DRIVER
    at CheckVkSuccessImpl (../../third_party/dawn/src/dawn/native/vulkan/VulkanError.cpp:88)
    at CreateVkInstance (../../third_party/dawn/src/dawn/native/vulkan/BackendVk.cpp:458)
    at Initialize (../../third_party/dawn/src/dawn/native/vulkan/BackendVk.cpp:344)
    at Create (../../third_party/dawn/src/dawn/native/vulkan/BackendVk.cpp:266)
    at operator() (../../third_party/dawn/src/dawn/native/vulkan/BackendVk.cpp:521)
```
