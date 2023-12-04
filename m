From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 75/96] release-haskell: Correctly disable hls jobs on ghc 8.10.7
Date: Mon, 04 Dec 2023 18:06:39 +0000
Message-ID: <272097.patch.b629581dc937@nixpkgs.nixlore.dev>
In-Reply-To: <272097@nixpkgs.nixlore.dev>
References: <272097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272097/commits/b629581dc93787c611962c0b2580e8295b2991ac
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-haskell.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index b40a39ac8640..2e4a440a28f8 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -497,7 +497,7 @@ let
       funcmp = released;
       haskell-language-server = lib.subtractLists [
         # Support ceased as of 2.3.0.0
-        compilerNames.ghc810
+        compilerNames.ghc8107
       ] released;
       hoogle = lib.subtractLists [
         compilerNames.ghc962
