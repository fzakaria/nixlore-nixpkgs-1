From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] coolercontrol.*: nixfmt, drop meta-wide "with lib"
Date: Mon, 16 Dec 2024 13:29:30 +0000
Message-ID: <365598.patch.10dde36bc630@nixpkgs.nixlore.dev>
In-Reply-To: <365598@nixpkgs.nixlore.dev>
References: <365598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365598/commits/10dde36bc6303781cbd9eced1d6d7c73a855e613
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 029b8c50ea3fc4fa2dc1ce8495c36faf1d7b5578)
---
 .../system/coolercontrol/coolercontrol-liqctld.nix          | 4 +---
 .../system/coolercontrol/coolercontrol-ui-data.nix          | 4 +---
 pkgs/applications/system/coolercontrol/coolercontrold.nix   | 4 +---
 pkgs/applications/system/coolercontrol/default.nix          | 6 +++---
 4 files changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/system/coolercontrol/coolercontrol-liqctld.nix b/pkgs/applications/system/coolercontrol/coolercontrol-liqctld.nix
index f1912c13cafe..36a2df4ae413 100644
--- a/pkgs/applications/system/coolercontrol/coolercontrol-liqctld.nix
+++ b/pkgs/applications/system/coolercontrol/coolercontrol-liqctld.nix
@@ -14,9 +14,7 @@ python3.pkgs.buildPythonApplication {
   sourceRoot = "${src.name}/coolercontrol-liqctld";
   format = "pyproject";
 
-  nativeBuildInputs = with python3.pkgs; [
-    setuptools
-  ];
+  nativeBuildInputs = with python3.pkgs; [ setuptools ];
 
   propagatedBuildInputs = with python3.pkgs; [
     liquidctl
diff --git a/pkgs/applications/system/coolercontrol/coolercontrol-ui-data.nix b/pkgs/applications/system/coolercontrol/coolercontrol-ui-data.nix
index 2d616eccfa47..8175f29848db 100644
--- a/pkgs/applications/system/coolercontrol/coolercontrol-ui-data.nix
+++ b/pkgs/applications/system/coolercontrol/coolercontrol-ui-data.nix
@@ -20,9 +20,7 @@ buildNpmPackage {
     autoPatchelf node_modules/sass-embedded-linux-x64/dart-sass/src/dart
   '';
 
-  nativeBuildInputs = [
-    autoPatchelfHook
-  ];
+  nativeBuildInputs = [ autoPatchelfHook ];
 
   dontAutoPatchelf = true;
 
diff --git a/pkgs/applications/system/coolercontrol/coolercontrold.nix b/pkgs/applications/system/coolercontrol/coolercontrold.nix
index 104ea764ce05..76c42cf30039 100644
--- a/pkgs/applications/system/coolercontrol/coolercontrold.nix
+++ b/pkgs/applications/system/coolercontrol/coolercontrold.nix
@@ -20,9 +20,7 @@ rustPlatform.buildRustPackage {
   useFetchCargoVendor = true;
   cargoHash = "sha256-ZAjaegUgNkKygXqskyeUkWpcqi1Jt7pE8GtqWlaP6/I=";
 
-  buildInputs = [
-    libdrm
-  ];
+  buildInputs = [ libdrm ];
 
   postPatch = ''
     # copy the frontend static resources to a directory for embedding
diff --git a/pkgs/applications/system/coolercontrol/default.nix b/pkgs/applications/system/coolercontrol/default.nix
index 12685b224918..89cb7f0e9c37 100644
--- a/pkgs/applications/system/coolercontrol/default.nix
+++ b/pkgs/applications/system/coolercontrol/default.nix
@@ -14,12 +14,12 @@ let
     hash = "sha256-9l10X4uDv3KJz582QQMhqh38bwDtQVHm9HdAVNC6Kfg=";
   };
 
-  meta = with lib; {
+  meta = {
     description = "Monitor and control your cooling devices";
     homepage = "https://gitlab.com/coolercontrol/coolercontrol";
-    license = licenses.gpl3Plus;
+    license = lib.licenses.gpl3Plus;
     platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       codifryed
       OPNA2608
     ];
