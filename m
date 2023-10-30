From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pandoc closure size has exploded again
Date: Mon, 30 Oct 2023 18:52:37 +0000
Message-ID: <264399.c1785849396@nixpkgs.nixlore.dev>
In-Reply-To: <264399@nixpkgs.nixlore.dev>
References: <264399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264399#issuecomment-1785849396
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/nix/store/z7304ayw334d6cfr8aljfsdhrmx88k73-pandoc-2.19.2` (from 8acef304efe70152463a6399f73e636bcc363813), before the size bump, does not depend on any build-time dependency. Neither GHC, neither any Haskell lib.

`/nix/store/np2f5g1x25fgkp6q10n5p14352899km7-pandoc-cli-0.1.1.1`, (from fe1e9d524b7ac9fac5f8be3ea2a7d177a5a4b4dc), depends on GHC and the whole haskell build input closure. It probably shouldn't.

The size bump comes likely from there.

-----------------------

Looking at the blame history, it seems like we already accidentally ended up with GHC  in the closure. @Profpatsch fixed that with 6f693a9afe846e5ba6c4de551e63a91e4b246f6b  back then.

----------

Edit:

I suspect this size bump comes from the pandoc-3.1.8 dependency:

```
 strings ./result/bin/pandoc | grep /nix/store
/nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/ld-linux-x86-64.so.2
/nix/store/y27p4hb1b19adypnygwl01ns4pxrhy5j-libffi-3.4.4/lib:/nix/store/bsb4z6yw6v3kz7vmf1m4gh4flf9kj1ck-gmp-with-cxx-6.3.0/lib:/nix/store/s5gzrzha72q79v92wqq61x9ir8xiwbxk-zlib-1.3/lib:/nix/store/ilmq4w6lwy53nsapyr4nlg6sq7s4xhv0-lua-5.4.6/lib:/nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-warp-3.3.25/etc
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-warp-3.3.25/libexec/x86_64-linux-ghc-9.4.7/warp-3.3.25
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-warp-3.3.25/share/x86_64-linux-ghc-9.4.7/warp-3.3.25
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-warp-3.3.25/lib/ghc-9.4.7/x86_64-linux-ghc-9.4.7
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-warp-3.3.25/lib/ghc-9.4.7/x86_64-linux-ghc-9.4.7/warp-3.3.25-7IRchETtKV14CJ7k7sOw0r
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-warp-3.3.25/bin
/nix/store/xk2acjd6587wyskg85xg54lj89mrvrv0-pandoc-3.1.8/etc
/nix/store/xk2acjd6587wyskg85xg54lj89mrvrv0-pandoc-3.1.8/libexec/x86_64-linux-ghc-9.4.7/pandoc-3.1.8
/nix/store/l9mzh2nlq5qs50yfvb3ymphfpas0j7pd-pandoc-3.1.8-data/share/ghc-9.4.7/x86_64-linux-ghc-9.4.7/pandoc-3.1.8
/nix/store/xk2acjd6587wyskg85xg54lj89mrvrv0-pandoc-3.1.8/lib/ghc-9.4.7/x86_64-linux-ghc-9.4.7
/nix/store/xk2acjd6587wyskg85xg54lj89mrvrv0-pandoc-3.1.8/lib/ghc-9.4.7/x86_64-linux-ghc-9.4.7/pandoc-3.1.8-DUwbvTsa4nj3Hikhs5AQGF
/nix/store/xk2acjd6587wyskg85xg54lj89mrvrv0-pandoc-3.1.8/bin
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-pandoc-types-1.23.1/etc
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-pandoc-types-1.23.1/libexec/x86_64-linux-ghc-9.4.7/pandoc-types-1.23.1
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-pandoc-types-1.23.1/share/x86_64-linux-ghc-9.4.7/pandoc-types-1.23.1
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-pandoc-types-1.23.1/lib/ghc-9.4.7/x86_64-linux-ghc-9.4.7
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-pandoc-types-1.23.1/lib/ghc-9.4.7/x86_64-linux-ghc-9.4.7/pandoc-types-1.23.1-DY58Wpzj2EqJwcqJrsiukF
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-pandoc-types-1.23.1/bin
```
