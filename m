From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] haskell-modules/configuration-hackage2nix: remove default-package-override for gi-gdkx11
Date: Sun, 06 Apr 2025 16:02:40 +0000
Message-ID: <396589.patch.d768246c6c0c@nixpkgs.nixlore.dev>
In-Reply-To: <396589@nixpkgs.nixlore.dev>
References: <396589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396589/commits/d768246c6c0cb6f17763b969c557870dba7b665b
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have the following in stackage.yaml today:
  - gi-gdk ==3.0.29
  - gi-gdk4 ==4.0.10
  - gi-gdkx11 ==3.0.16
  - gi-gdkx114 ==4.0.9

This should be alright.
---
 .../haskell-modules/configuration-hackage2nix/main.yaml         | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index aaceb2f80ab7..b1948db0ebae 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -24,8 +24,6 @@
 # tracked in stackage.yaml. Adding conflicting overrides with stackage here will
 # not work.
 default-package-overrides:
-  # gi-gdkx11-4.x requires gtk-4.x, but stackage still restricts gi-gtk to 3.*
-  - gi-gdkx11 < 4
   # 2021-11-09: ghc-bignum is bundled starting with 9.0.1; only 1.0 builds with GHCs prior to 9.2.1
   - ghc-bignum == 1.0
   - extensions < 0.1.0.2 # Incompatible with Cabal < 3.12, the newest extensions version is only needed on ghc 9.10
