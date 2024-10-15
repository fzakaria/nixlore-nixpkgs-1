From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fwupd: 1.9.25 -> 1.9.26
Date: Tue, 15 Oct 2024 12:18:18 +0000
Message-ID: <348780.patch.7f628d93dbdc@nixpkgs.nixlore.dev>
In-Reply-To: <348780@nixpkgs.nixlore.dev>
References: <348780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348780/commits/7f628d93dbdcb91b89f78d35ce0fc0593d0c3e3a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fwupd/fwupd/compare/1.9.25...1.9.26

Changelog: https://github.com/fwupd/fwupd/releases/tag/1.9.26
---
 pkgs/by-name/fw/fwupd/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fw/fwupd/package.nix b/pkgs/by-name/fw/fwupd/package.nix
index 78f66d1ec540..5494883d7770 100644
--- a/pkgs/by-name/fw/fwupd/package.nix
+++ b/pkgs/by-name/fw/fwupd/package.nix
@@ -50,6 +50,7 @@
   libmbim,
   libcbor,
   xz,
+  versionCheckHook,
   nix-update-script,
   enableFlashrom ? false,
   enablePassim ? false,
@@ -123,7 +124,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fwupd";
-  version = "1.9.25";
+  version = "1.9.26";
 
   # libfwupd goes to lib
   # daemon, plug-ins and libfwupdplugin go to out
@@ -140,8 +141,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "fwupd";
     repo = "fwupd";
-    rev = finalAttrs.version;
-    hash = "sha256-Yfj2Usto4BSnnBSvffdF02UeK4Ys8ZKzEsxrd2/XZe8=";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-OjVmJ86gqjKRubkhFjSK9mP5VR1XrMlpG7YEbzzHYAI=";
   };
 
   patches = [
@@ -342,6 +343,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   separateDebugInfo = true;
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/fwupdtool";
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
+
   passthru = {
     updateScript = nix-update-script { };
     filesInstalledToEtc = [
