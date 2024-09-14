From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/85] haskellPackages: update hackage
Date: Sat, 14 Sep 2024 16:46:39 +0000
Message-ID: <339272.c2351056650@nixpkgs.nixlore.dev>
In-Reply-To: <339272@nixpkgs.nixlore.dev>
References: <339272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339272#issuecomment-2351056650
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notable regressions I have noticed so far: pcg-random (aarch64-linux only), HLS (9.4.7) dhall-toml, and dhall-docs

- https://hydra.nixos.org/build/272381297
- https://hydra.nixos.org/build/272365951
- https://hydra.nixos.org/build/272389113
- https://hydra.nixos.org/build/272367423

This seems to be related with the changed handling of ncurses in our GHC expression. This influences the terminfo package which has a changed package db entry now:

```diff
--- /nix/store/wsjvk8znfjimb6jc9m2mg50q1dyf4zi4-ghc-9.6.6/lib/ghc-9.6.6/lib/package.conf.d/terminfo-0.4.1.6.conf	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/0ac7ys577fvpihm342v5fpgzcqwkw41z-ghc-9.6.6/lib/ghc-9.6.6/lib/package.conf.d/terminfo-0.4.1.6.conf	1970-01-01 01:00:01.000000000 +0100
@@ -25,24 +25,15 @@
     System.Console.Terminfo.Keys
 
 import-dirs:          ${pkgroot}/../lib/aarch64-linux-ghc-9.6.6/terminfo-0.4.1.6
-library-dirs:
-    ${pkgroot}/../lib/aarch64-linux-ghc-9.6.6/terminfo-0.4.1.6
-    /nix/store/qmckz7yxdzs3ijms4g6ym25k9kjvvf8w-ncurses-6.4.20221231/lib
-
-dynamic-library-dirs:
-    ${pkgroot}/../lib/aarch64-linux-ghc-9.6.6
-    /nix/store/qmckz7yxdzs3ijms4g6ym25k9kjvvf8w-ncurses-6.4.20221231/lib
-
+library-dirs:         ${pkgroot}/../lib/aarch64-linux-ghc-9.6.6/terminfo-0.4.1.6
+dynamic-library-dirs: ${pkgroot}/../lib/aarch64-linux-ghc-9.6.6
 data-dir:
     ${pkgroot}/../share/aarch64-linux-ghc-9.6.6/terminfo-0.4.1.6
 
 hs-libraries:         HSterminfo-0.4.1.6
 extra-libraries:      tinfo
-include-dirs:
-    /nix/store/2jypnc3s7vqc92k20mlbdbq11phgxdid-ncurses-6.4.20221231-dev/include
-
 depends:              base-4.18.2.1
-haddock-interfaces: "${pkgroot}/../../../../fdycvh2hn15mpv3iy9434ahj5ry2rjp0-ghc-9.6.6-doc/share/doc/ghc/html/libraries/terminfo-0.4.1.6/terminfo.haddock"
+haddock-interfaces: "${pkgroot}/../../../../yl3xznbsb4yhyd5c0dgp2c9xlmx3gjdr-ghc-9.6.6-doc/share/doc/ghc/html/libraries/terminfo-0.4.1.6/terminfo.haddock"
 
 
-haddock-html: "${pkgroot}/../../../../fdycvh2hn15mpv3iy9434ahj5ry2rjp0-ghc-9.6.6-doc/share/doc/ghc/html/libraries/terminfo-0.4.1.6"
+haddock-html: "${pkgroot}/../../../../yl3xznbsb4yhyd5c0dgp2c9xlmx3gjdr-ghc-9.6.6-doc/share/doc/ghc/html/libraries/terminfo-0.4.1.6"
```

Notably, the ncurses' `/lib` and `/include` dirs are forgotten about. The challenge is going to be reintroducing that without breaking cross-compilation of GHC…
