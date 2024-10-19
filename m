From: "Zhenbo Li" <lizhenbo@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Run nixfmt
Date: Sat, 19 Oct 2024 18:10:54 +0000
Message-ID: <349832.patch.89e25822d8c7@nixpkgs.nixlore.dev>
In-Reply-To: <349832@nixpkgs.nixlore.dev>
References: <349832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349832/commits/89e25822d8c772e950d93e908b79cc0df0137eec
X-GitHub-Login: Endle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfarranger/package.nix | 26 ++++++++++++-------------
 1 file changed, 12 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/pd/pdfarranger/package.nix b/pkgs/by-name/pd/pdfarranger/package.nix
index 05347f948016..ed832c2be816 100644
--- a/pkgs/by-name/pd/pdfarranger/package.nix
+++ b/pkgs/by-name/pd/pdfarranger/package.nix
@@ -22,20 +22,15 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-94qziqJaKW8/L/6+U1yojxdG8BmeAStn+qbfGemTrVA=";
   };
 
-  nativeBuildInputs =
-    [ wrapGAppsHook3 ]
-    ++ lib.optionals stdenv.isDarwin [
-      gettext
-    ];
+  nativeBuildInputs = [ wrapGAppsHook3 ] ++ lib.optionals stdenv.isDarwin [ gettext ];
 
-  postPatch =
-    lib.optionalString stdenv.isDarwin ''
-      LINTL="${lib.getLib gettext}/lib/libintl.8.dylib"
-      substituteInPlace pdfarranger/pdfarranger.py --replace-fail \
-        "return 'libintl.8.dylib'" \
-        "return '$LINTL'"
-      unset LINTL
-    '';
+  postPatch = lib.optionalString stdenv.isDarwin ''
+    LINTL="${lib.getLib gettext}/lib/libintl.8.dylib"
+    substituteInPlace pdfarranger/pdfarranger.py --replace-fail \
+      "return 'libintl.8.dylib'" \
+      "return '$LINTL'"
+    unset LINTL
+  '';
 
   build-system = with python3Packages; [ setuptools ];
 
@@ -64,7 +59,10 @@ python3Packages.buildPythonApplication rec {
     inherit (src.meta) homepage;
     description = "Merge or split pdf documents and rotate, crop and rearrange their pages using a graphical interface";
     mainProgram = "pdfarranger";
-    maintainers = with lib.maintainers; [ symphorien endle ];
+    maintainers = with lib.maintainers; [
+      symphorien
+      endle
+    ];
     license = lib.licenses.gpl3Plus;
     changelog = "https://github.com/pdfarranger/pdfarranger/releases/tag/${version}";
   };
