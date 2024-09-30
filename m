From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luaPackages, vimPlugins: update on 2024-09-30
Date: Mon, 30 Sep 2024 17:56:12 +0000
Message-ID: <345555.c2383834083@nixpkgs.nixlore.dev>
In-Reply-To: <345555@nixpkgs.nixlore.dev>
References: <345555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345555#issuecomment-2383834083
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to fix botan on x86 darwin, that's the rehex dependency failure. But, it does that on the master branch currently.
```bash
-Wshorten-64-to-32 -Wcomma -Wdocumentation -DBOTAN_IS_BEING_BUILT  -I build/include/public -I build/include/internal  -isystem build/include/external -c src/cli/tls_client.cpp -o build/obj/cli/tls_client.o
       > src/cli/sandbox.cpp:18:13: error: 'sandbox.h' file not found with <angled> include; use "quotes" instead
       >    #include <sandbox.h>
       >             ^~~~~~~~~~~
       >             "sandbox.h"
       > src/cli/sandbox.cpp:104:9: error: no member named 'sandbox_init' in the global namespace
       >    if(::sandbox_init(kSBXProfileNoWriteExceptTemporary, SANDBOX_NAMED, nullptr) < 0) {
       >       ~~^
       > src/cli/sandbox.cpp:104:22: error: use of undeclared identifier 'kSBXProfileNoWriteExceptTemporary'
       >    if(::sandbox_init(kSBXProfileNoWriteExceptTemporary, SANDBOX_NAMED, nullptr) < 0) {
       >                      ^
       > src/cli/sandbox.cpp:104:57: error: use of undeclared identifier 'SANDBOX_NAMED'
       >    if(::sandbox_init(kSBXProfileNoWriteExceptTemporary, SANDBOX_NAMED, nullptr) < 0) {
       >                                                         ^
       > 4 errors generated.
       > make: *** [Makefile:1602: build/obj/cli/sandbox.o] Error 1
       > make: *** Waiting for unfinished jobs....
       For full logs, run 'nix log /nix/store/d4blqix0la0wjzxr11jiydnyyk1qvp83-botan-3.5.0.drv'.
```
