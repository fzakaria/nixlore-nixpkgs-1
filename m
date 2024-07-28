From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] emacs: inherit files in melpaBuild to make nixf-tidy CI happy
Date: Sun, 28 Jul 2024 06:33:28 +0000
Message-ID: <330589.patch.bdd773414192@nixpkgs.nixlore.dev>
In-Reply-To: <330589@nixpkgs.nixlore.dev>
References: <330589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330589/commits/bdd77341419276125dbae522fa4a8a16cc895ecf
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs/build-support/melpa.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/build-support/melpa.nix b/pkgs/applications/editors/emacs/build-support/melpa.nix
index 4a22ea195a98..718a0c4d2c1c 100644
--- a/pkgs/applications/editors/emacs/build-support/melpa.nix
+++ b/pkgs/applications/editors/emacs/build-support/melpa.nix
@@ -66,7 +66,7 @@ libBuildHelper.extendMkDerivation' genericBuild (finalAttrs:
   */
 , recipe ? (writeText "${finalAttrs.pname}-recipe" ''
     (${finalAttrs.ename} :fetcher git :url ""
-              ${lib.optionalString (finalAttrs.files or null != null) ":files ${finalAttrs.files}"})
+              ${lib.optionalString (finalAttrs.files != null) ":files ${finalAttrs.files}"})
   '')
 , preUnpack ? ""
 , postUnpack ? ""
@@ -79,7 +79,7 @@ libBuildHelper.extendMkDerivation' genericBuild (finalAttrs:
   elpa2nix = args.elpa2nix or ./elpa2nix.el;
   melpa2nix = args.melpa2nix or ./melpa2nix.el;
 
-  inherit commit ename recipe;
+  inherit commit ename files recipe;
 
   packageBuild = args.packageBuild or packageBuild;
 
