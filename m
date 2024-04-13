From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discount: 2.2.7b -> 3.0.0d
Date: Sat, 13 Apr 2024 19:35:24 +0000
Message-ID: <289126.c2053739880@nixpkgs.nixlore.dev>
In-Reply-To: <289126@nixpkgs.nixlore.dev>
References: <289126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289126#issuecomment-2053739880
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 289126` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- calligra

  3 packages failed to build:

- haskellPackages.discount
- haskellPackages.discount.doc
- pdfpc

  16 packages built:

- discount
- ejson
- jsduck
- kile
- labplot
- libsForQt5.discover (plasma5Packages.discover)
- libsForQt5.kdepim-addons (plasma5Packages.kdepim-addons)
- libsForQt5.kmail (plasma5Packages.kmail)
- libsForQt5.kmail.doc (plasma5Packages.kmail.doc)
- libsForQt5.kontact (plasma5Packages.kontact)
- libsForQt5.okular (plasma5Packages.okular)
- minder
- mpd-notification
- notes-up
- peruse
- thiefmd

the two build failures are new
```
Running phase: buildPhase
Preprocessing library for discount-0.1.1..
compiling dist/build/Text/Discount_hsc_make.c failed (exit code 1)
rsp file was: "dist/build/Text/hsc2hscall215-0.rsp"
command was: /nix/store/ac1hb5dc2z4biwgy8mjrhlifffkkrvdq-gcc-wrapper-13.2.0/bin/gcc -c dist/build/Text/Discount_hsc_make.c -o dist/build/Text/Discount_hsc_make.o -fuse-ld=gold -D__GLASGOW_HASKELL__=906 -Dlinux_BUILD_OS=1 -Dx86_64_BUILD_ARCH=1 -Dlinux_HOST_OS=1 -Dx86_64_HOST_ARCH=1 -I/nix/store/0j1iji9dbg07ff82z50k1f1svc09w3cn-discount-3.0.0d/include -I/nix/store/0j1iji9dbg07ff82z50k1f1svc09w3cn-discount-3.0.0d/include -Idist/build/autogen -Idist/build/global-autogen -include dist/build/autogen/cabal_macros.h -I/nix/store/p64ngk1v9d63lnrnyq0cynjd8jdk5jfa-ghc-9.6.4/lib/ghc-9.6.4/lib/../lib/x86_64-linux-ghc-9.6.4/bytestring-0.11.5.3/include -I/nix/store/p64ngk1v9d63lnrnyq0cynjd8jdk5jfa-ghc-9.6.4/lib/ghc-9.6.4/lib/../lib/x86_64-linux-ghc-9.6.4/base-4.18.2.0/include -I/nix/store/vyfa79pccinnfgz3ggrlp1m4hjpvrvz5-gmp-with-cxx-6.3.0-dev/include -I/nix/store/p64ngk1v9d63lnrnyq0cynjd8jdk5jfa-ghc-9.6.4/lib/ghc-9.6.4/lib/../lib/x86_64-linux-ghc-9.6.4/ghc-bignum-1.3/include -I/nix/store/s70sxxwsbn30cl4ayn7s0kwssg3mcfrk-elfutils-0.191-dev/include -I/nix/store/g3m9mvzid3x524il0c3g44l23848ar5j-libffi-3.4.6-dev/include -I/nix/store/p64ngk1v9d63lnrnyq0cynjd8jdk5jfa-ghc-9.6.4/lib/ghc-9.6.4/lib/../lib/x86_64-linux-ghc-9.6.4/rts-1.0.2/include -I/nix/store/p64ngk1v9d63lnrnyq0cynjd8jdk5jfa-ghc-9.6.4/include/
error: Discount.hsc: In function ‘main’:
Discount.hsc:80:37: error: ‘MKD_NORELAXED’ undeclared (first use in this function); did you mean ‘MKD_NOHEADER’?
Discount.hsc:22:97: note: in definition of macro ‘hsc_mkopt’
Discount.hsc:80:37: note: each undeclared identifier is reported only once for each function it appears in
Discount.hsc:22:97: note: in definition of macro ‘hsc_mkopt’
Discount.hsc:113:37: error: ‘MKD_NODLIST’ undeclared (first use in this function)
Discount.hsc:22:97: note: in definition of macro ‘hsc_mkopt’
```
Seems like an issue with the haskell bindings which maybe also could use a bump. Leaving it for a separate pr
