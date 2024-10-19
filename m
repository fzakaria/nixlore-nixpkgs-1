From: "Zhenbo Li" <lizhenbo@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pdfarranger: Add macOS support
Date: Sat, 19 Oct 2024 18:10:51 +0000
Message-ID: <349832.patch.8354a77da5f7@nixpkgs.nixlore.dev>
In-Reply-To: <349832@nixpkgs.nixlore.dev>
References: <349832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349832/commits/8354a77da5f7897ecb8a018b72eb99059239a9cc
X-GitHub-Login: Endle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfarranger/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdfarranger/package.nix b/pkgs/by-name/pd/pdfarranger/package.nix
index 8050e5af6755..0fc664102619 100644
--- a/pkgs/by-name/pd/pdfarranger/package.nix
+++ b/pkgs/by-name/pd/pdfarranger/package.nix
@@ -6,6 +6,7 @@
   gtk3,
   poppler_gi,
   libhandy,
+  pkgs,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -20,7 +21,15 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-94qziqJaKW8/L/6+U1yojxdG8BmeAStn+qbfGemTrVA=";
   };
 
-  nativeBuildInputs = [ wrapGAppsHook3 ];
+  nativeBuildInputs = [ wrapGAppsHook3 ]
+  ++ lib.optionals pkgs.stdenv.isDarwin [
+    pkgs.gettext
+  ];
+
+  patchPhase = '' '' + lib.optionals pkgs.stdenv.isDarwin  ''
+    LINTL="${lib.getLib pkgs.gettext}/lib/libintl.8.dylib"
+    sed -i "s@return 'libintl.8.dylib'@return '$LINTL'@" pdfarranger/pdfarranger.py
+  '';
 
   build-system = with python3Packages; [ setuptools ];
 
@@ -49,7 +58,6 @@ python3Packages.buildPythonApplication rec {
     inherit (src.meta) homepage;
     description = "Merge or split pdf documents and rotate, crop and rearrange their pages using a graphical interface";
     mainProgram = "pdfarranger";
-    platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ symphorien ];
     license = lib.licenses.gpl3Plus;
     changelog = "https://github.com/pdfarranger/pdfarranger/releases/tag/${version}";
