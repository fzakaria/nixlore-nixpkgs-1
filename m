From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] haskellPackages: add aarch64-android-prebuilt to release-haskell jobset on ghc 9.10
Date: Tue, 12 Nov 2024 22:39:42 +0000
Message-ID: <355543.patch.2e79a5a3aefd@nixpkgs.nixlore.dev>
In-Reply-To: <355543@nixpkgs.nixlore.dev>
References: <355543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355543/commits/2e79a5a3aefd6588193c4da7d2f58ed41e17d6b8
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-haskell.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index ad737ea57108..315e94e73a79 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -515,6 +515,14 @@ let
                   ;
               };
 
+              haskell.packages.ghc910 = {
+                inherit (packagePlatforms pkgs.pkgsCross.aarch64-android-prebuilt.haskell.packages.ghc910)
+                  ghc
+                  hello
+                  microlens
+                  ;
+              };
+
               haskell.packages.ghcHEAD = {
                 inherit (packagePlatforms pkgs.pkgsCross.ghcjs.haskell.packages.ghcHEAD)
                   ghc
