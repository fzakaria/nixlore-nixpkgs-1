From: "Junji Hashimoto" <junji.hashimoto@gree.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ihaskell: Fix package dataset path
Date: Mon, 06 Jan 2025 00:20:23 +0000
Message-ID: <371302.patch.5e29f083f80f@nixpkgs.nixlore.dev>
In-Reply-To: <371302@nixpkgs.nixlore.dev>
References: <371302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371302/commits/5e29f083f80f7c0d04dbe8d954100af7acc97923
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/haskell/ihaskell/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/haskell/ihaskell/wrapper.nix b/pkgs/development/tools/haskell/ihaskell/wrapper.nix
index 14c9ae409c22..21984b6e8da4 100644
--- a/pkgs/development/tools/haskell/ihaskell/wrapper.nix
+++ b/pkgs/development/tools/haskell/ihaskell/wrapper.nix
@@ -22,7 +22,7 @@ let
   );
   ihaskellSh = writeScriptBin "ihaskell-notebook" ''
     #! ${stdenv.shell}
-    export GHC_PACKAGE_PATH="$(echo ${ihaskellEnv}/lib/*/package.conf.d| tr ' ' ':'):$GHC_PACKAGE_PATH"
+    export GHC_PACKAGE_PATH="$(${ihaskellEnv}/bin/ghc --print-global-package-db):$GHC_PACKAGE_PATH"
     export PATH="${
       lib.makeBinPath ([
         ihaskellEnv
