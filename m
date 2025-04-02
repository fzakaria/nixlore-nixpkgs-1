From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] haskellPackages.ghcide: remove patch since merged
Date: Wed, 02 Apr 2025 00:46:07 +0000
Message-ID: <395339.patch.efeaa7858ba3@nixpkgs.nixlore.dev>
In-Reply-To: <395339@nixpkgs.nixlore.dev>
References: <395339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395339/commits/efeaa7858ba3619a4924bc758cda71df82898620
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index b5ec7ccef4a2..aa7e4e7ea1e7 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -145,14 +145,6 @@ self: super: {
         dontCheck
       ];
 
-  ghcide = appendPatch (pkgs.fetchpatch {
-    name = "ghcide-ghc-9.8.3.patch";
-    url = "https://github.com/haskell/haskell-language-server/commit/6d0a6f220226fe6c1cb5b6533177deb55e755b0b.patch";
-    sha256 = "1jwxldar9qzkg2z6vsx8f2yih3vkf4yjk9p3mryv0azn929qn3h1";
-    stripLen = 1;
-    excludes = [ "cabal.project" ];
-  }) super.ghcide;
-
   # For -f-auto see cabal.project in haskell-language-server.
   ghc-lib-parser-ex = addBuildDepend self.ghc-lib-parser (disableCabalFlag "auto" super.ghc-lib-parser-ex);
 
