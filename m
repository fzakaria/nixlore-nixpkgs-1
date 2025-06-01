From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] elmPackages.elm-verify-examples: fix build
Date: Sun, 01 Jun 2025 21:38:47 +0000
Message-ID: <413046.patch.0b3a725fa313@nixpkgs.nixlore.dev>
In-Reply-To: <413046@nixpkgs.nixlore.dev>
References: <413046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413046/commits/0b3a725fa31302f66103a471012c288982a7e7e1
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

elm-verify-examples doesn't depend on elmi-to-json anymore.
---
 .../compilers/elm/packages/node/default.nix            | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/development/compilers/elm/packages/node/default.nix b/pkgs/development/compilers/elm/packages/node/default.nix
index 6e0f9c4055c4..27a3b357095d 100644
--- a/pkgs/development/compilers/elm/packages/node/default.nix
+++ b/pkgs/development/compilers/elm/packages/node/default.nix
@@ -45,7 +45,7 @@ with elmLib;
 
   elm-verify-examples =
     let
-      patched = patchBinwrap [ elmi-to-json ] nodePkgs.elm-verify-examples // {
+      patched = nodePkgs.elm-verify-examples // {
         meta =
           with lib;
           nodePkgs.elm-verify-examples.meta
@@ -59,14 +59,6 @@ with elmLib;
     in
     patched.override (old: {
       inherit ESBUILD_BINARY_PATH;
-      preRebuild =
-        (old.preRebuild or "")
-        + ''
-          # This should not be needed (thanks to binwrap* being nooped) but for some reason it still needs to be done
-          # in case of just this package
-          # TODO: investigate, same as for elm-coverage below
-          sed 's/\"install\".*/\"install\":\"echo no-op\",/g' --in-place node_modules/elmi-to-json/package.json
-        '';
     });
 
   elm-coverage =
