From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] haskell: rename makeGhc -> callGhc
Date: Thu, 30 Jan 2025 17:06:15 +0000
Message-ID: <378063.patch.d727984de81e@nixpkgs.nixlore.dev>
In-Reply-To: <378063@nixpkgs.nixlore.dev>
References: <378063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378063/commits/d727984de81ef94c9127e18ed3db3b72e101a471
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-packages.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 7e58224a93f2..70a74e86c374 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -132,7 +132,8 @@ let
         lib.mergeAttrsList
       ];
 
-  makeGhc =
+  # callPackage a GHC expression and apply the rule given as the second argument.
+  callGhc =
     filename:
     {
       bootPkgsAttr,
@@ -182,7 +183,7 @@ let
       (lib.mapAttrs' (
         filename: versionParts: {
           name = "ghc${lib.concatStrings versionParts}";
-          value = makeGhc (exprDir + "/${filename}") (matchGhcRules versionParts);
+          value = callGhc (exprDir + "/${filename}") (matchGhcRules versionParts);
         }
       ))
     ];
@@ -383,7 +384,7 @@ in
           # TODO(@sternensemann): can we avoid tracking the version in two places?
           majorMinor = "9.13";
           ghc =
-            makeGhc ../development/compilers/ghc/head.nix
+            callGhc ../development/compilers/ghc/head.nix
               # GHC's master branch always has an odd version minor number.
               # Our rules/configurations use the even version number of the following release.
               ghcRules.${toGhcReleaseSeriesVersion majorMinor};
