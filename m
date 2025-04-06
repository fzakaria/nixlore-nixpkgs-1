From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] haskell-modules/configuration-hackage2nix: remove default-package-override for xmonad-contrib
Date: Sun, 06 Apr 2025 16:02:42 +0000
Message-ID: <396589.patch.62f7cfdd636d@nixpkgs.nixlore.dev>
In-Reply-To: <396589@nixpkgs.nixlore.dev>
References: <396589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396589/commits/62f7cfdd636d019291c538e3168708026de4d520
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have the following in stackage.yaml today:
  - xmonad ==0.18.0
  - xmonad-contrib ==0.18.1

This should be alright.
---
 .../haskell-modules/configuration-hackage2nix/main.yaml         | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index bb671a14bd45..f8a1db921079 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -30,8 +30,6 @@ default-package-overrides:
   - chs-cabal < 0.1.1.2 # Incompatible with Cabal < 3.12
   # 2024-08-17: Stackage doesn't contain hnix-store-core >= 0.8 yet, so we need to restrict hnix-store-remote
   - hnix-store-remote < 0.7
-  # 2024-09-12: match xmonad 0.17.* from Stackage LTS
-  - xmonad-contrib < 0.18.1
   # 2024-11-01: no release version of http2/3 supports http-semantics >= 0.3.0 at the moment
   - http-semantics < 0.3.0
   # 2024-12-23: last version to be compatible with Stackage LTS 22/23 (due to data-default)
