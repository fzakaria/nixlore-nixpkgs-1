From: "ebardie" <ebardie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq, search index error
Date: Wed, 26 Feb 2025 16:48:48 +0000
Message-ID: <264885.c2685625572@nixpkgs.nixlore.dev>
In-Reply-To: <264885@nixpkgs.nixlore.dev>
References: <264885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264885#issuecomment-2685625572
X-GitHub-Login: ebardie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a potential work around in [this comment on Logseq's ticket 10851](https://github.com/logseq/logseq/issues/10851#issuecomment-2644241686)

For me the issue initially presents as:
```
16:35:15.000 › Error: libstdc++.so.6: cannot open shared object file: No such file or directory: logseq_local_/home/ebardie/logseq/home                                                                                                                                          
16:35:15.001 › cannot unlink search db: Error: ENOENT: no such file or directory, unlink '/home/ebardie/.config/Logseq/search/logseq_local__home_ebardie_logseq_home'                                                                                                            
    at Object.unlinkSync (node:fs:1885:11)                                                                                                                                                                                                                                       
    at $electron$search$open_db_BANG_$$ (/home/ebardie/logseq.app/electron.js:14542:42)                                                                                                                                                                                          
    at $electron$search$get_or_open_db$$ (/home/ebardie/logseq.app/electron.js:14584:3)                                                                                                                                                                                          
    at $electron$search$upsert_pages_BANG_$$ (/home/ebardie/logseq.app/electron.js:14588:41)                                                                                                                                                                                     
    at /home/ebardie/logseq.app/electron.js:15533:62                                                                                                                                                                                                                             
    at $JSCompiler_prototypeAlias$$.$cljs$core$IFn$_invoke$arity$2$ (/home/ebardie/logseq.app/electron.js:9476:178)                                                                                                                                                              
    at /home/ebardie/logseq.app/electron.js:16134:76                                                                                                                                                                                                                             
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:83740)                                                                                                                                                                                                         
    at WebContents.emit (node:events:519:28) 
```
which is resolveable by `LD_LIBRARY_PATH=/nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib logseq`

**but** that just leads to:
```
16:39:29.873 › Error: The module '/home/ebardie/logseq.app/node_modules/better-sqlite3/build/Release/better_sqlite3.node'
was compiled against a different Node.js version using
NODE_MODULE_VERSION 118. This version of Node.js requires
NODE_MODULE_VERSION 125. Please try re-compiling or re-installing
the module (for instance, using `npm rebuild` or `npm install`).: logseq_local_/home/ebardie/logseq/home
16:39:29.873 › cannot unlink search db: Error: ENOENT: no such file or directory, unlink '/home/ebardie/.config/Logseq/search/logseq_local__home_ebardie_logseq_home'
    at Object.unlinkSync (node:fs:1885:11)
    at $electron$search$open_db_BANG_$$ (/home/ebardie/logseq.app/electron.js:14542:42)
    at $electron$search$get_or_open_db$$ (/home/ebardie/logseq.app/electron.js:14584:3)
    at $electron$search$upsert_pages_BANG_$$ (/home/ebardie/logseq.app/electron.js:14588:41)
    at /home/ebardie/logseq.app/electron.js:15533:62
    at $JSCompiler_prototypeAlias$$.$cljs$core$IFn$_invoke$arity$2$ (/home/ebardie/logseq.app/electron.js:9476:178)
    at /home/ebardie/logseq.app/electron.js:16134:76
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:83740)
    at WebContents.emit (node:events:519:28)
```
which looks like the issue resolved in [the LogSeq ticket comment I mentioned earlier](https://github.com/logseq/logseq/issues/10851#issuecomment-2644241686).
