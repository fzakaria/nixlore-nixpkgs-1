From: "rodfersou" <rodfersou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xeus-cling broken
Date: Tue, 30 Jul 2024 10:45:21 +0000
Message-ID: <306782.c2258048237@nixpkgs.nixlore.dev>
In-Reply-To: <306782@nixpkgs.nixlore.dev>
References: <306782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306782#issuecomment-2258048237
X-GitHub-Login: rodfersou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thomasjm I'm using your version, but things are still broken here..
```c++
/nix/store/m6zw8s1l3a0i19idb8g8ygsxbiwq2q71-libcxx-16.0.6-dev/include/c++/v1/cstdlib:103:1: note: using declaration annotated with 'using_if_exists' here
using ::size_t _LIBCPP_USING_IF_EXISTS;
^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
Replaced symbol at_quick_exit cannot be found in JIT!
Error: signal 11:
0   xcpp                                0x0000000104dd23d0 _Z7handleri + 48
1   libsystem_platform.dylib            0x000000018df23584 _sigtramp + 56
2   libxeus-cling.0.15.3.dylib          0x000000010f8dad68 _ZN5clang11DeclContext10removeDeclEPNS_4DeclE + 568
3   libxeus-cling.0.15.3.dylib          0x000000010f8dad68 _ZN5clang11DeclContext10removeDeclEPNS_4DeclE + 568
4   libxeus-cling.0.15.3.dylib          0x000000010c691550 _ZN5cling12DeclUnloader9VisitDeclEPN5clang4DeclE + 256
5   libxeus-cling.0.15.3.dylib          0x000000010c691588 _ZN5cling12DeclUnloader14VisitNamedDeclEPN5clang9NamedDeclE + 28
6   libxeus-cling.0.15.3.dylib          0x000000010c70d9c0 _ZN5cling19TransactionUnloader18unloadDeclarationsEPNS_11TransactionERNS_12DeclUnloaderE + 292
7   libxeus-cling.0.15.3.dylib          0x000000010c70dcec _ZN5cling19TransactionUnloader17RevertTransactionEPNS_11TransactionE + 448
8   libxeus-cling.0.15.3.dylib          0x000000010c6de3a4 _ZN5cling11Interpreter6unloadERNS_11TransactionE + 240
9   libxeus-cling.0.15.3.dylib          0x000000010c6d23a8 _ZN5cling17IncrementalParser17commitTransactionERN4llvm14PointerIntPairIPNS_11TransactionELj2ENS0_12EParseResultENS1_21PointerLikeTypeTraitsIS4_EENS1_18PointerIntPairInfoIS4_Lj2ES7_EEEEb + 976
```
