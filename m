From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 76/87] top-level/release-haskell.nix: restore primitive builds
Date: Sat, 27 Apr 2024 12:53:47 +0000
Message-ID: <307204.patch.0f28cc203ce2@nixpkgs.nixlore.dev>
In-Reply-To: <307204@nixpkgs.nixlore.dev>
References: <307204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307204/commits/0f28cc203ce26b3d7c0e791020d43384f431110e
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-haskell.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index aa44d8370c1c..a778583172b2 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -606,9 +606,9 @@ let
         compilerNames.ghc982
         compilerNames.ghc9101
       ] released;
-      primitive = lib.subtractLists released [
+      primitive = lib.subtractLists [
         compilerNames.ghc9101
-      ];
+      ] released;
       weeder = lib.subtractLists [
         compilerNames.ghc981
         compilerNames.ghc982
