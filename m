From: "Zhenbo Li" <lizhenbo@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] patch improvement
Date: Sat, 19 Oct 2024 18:10:53 +0000
Message-ID: <349832.patch.47862600256e@nixpkgs.nixlore.dev>
In-Reply-To: <349832@nixpkgs.nixlore.dev>
References: <349832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349832/commits/47862600256efd1927846a4f4e17ecfd7a62c57c
X-GitHub-Login: Endle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. add myself as maintainer
2. Use stdenv and gettext, remove pkgs
3. Use substituteInPlace
4. Use postPatch
5. Use optionalString
---
 pkgs/by-name/pd/pdfarranger/package.nix | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pd/pdfarranger/package.nix b/pkgs/by-name/pd/pdfarranger/package.nix
index 188e55bf09b1..05347f948016 100644
--- a/pkgs/by-name/pd/pdfarranger/package.nix
+++ b/pkgs/by-name/pd/pdfarranger/package.nix
@@ -6,7 +6,8 @@
   gtk3,
   poppler_gi,
   libhandy,
-  pkgs,
+  gettext,
+  stdenv,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -23,15 +24,17 @@ python3Packages.buildPythonApplication rec {
 
   nativeBuildInputs =
     [ wrapGAppsHook3 ]
-    ++ lib.optionals pkgs.stdenv.isDarwin [
-      pkgs.gettext
+    ++ lib.optionals stdenv.isDarwin [
+      gettext
     ];
 
-  patchPhase =
-    ''''
-    + lib.optionals pkgs.stdenv.isDarwin ''
-      LINTL="${lib.getLib pkgs.gettext}/lib/libintl.8.dylib"
-      sed -i "s@return 'libintl.8.dylib'@return '$LINTL'@" pdfarranger/pdfarranger.py
+  postPatch =
+    lib.optionalString stdenv.isDarwin ''
+      LINTL="${lib.getLib gettext}/lib/libintl.8.dylib"
+      substituteInPlace pdfarranger/pdfarranger.py --replace-fail \
+        "return 'libintl.8.dylib'" \
+        "return '$LINTL'"
+      unset LINTL
     '';
 
   build-system = with python3Packages; [ setuptools ];
@@ -61,7 +64,7 @@ python3Packages.buildPythonApplication rec {
     inherit (src.meta) homepage;
     description = "Merge or split pdf documents and rotate, crop and rearrange their pages using a graphical interface";
     mainProgram = "pdfarranger";
-    maintainers = with lib.maintainers; [ symphorien ];
+    maintainers = with lib.maintainers; [ symphorien endle ];
     license = lib.licenses.gpl3Plus;
     changelog = "https://github.com/pdfarranger/pdfarranger/releases/tag/${version}";
   };
