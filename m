From: "miyu" <miyu@allthingslinux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] Reuse buildInputs instead of repeating
Date: Sun, 13 Oct 2024 10:21:26 +0000
Message-ID: <348231.patch.b48989c1dfe9@nixpkgs.nixlore.dev>
In-Reply-To: <348231@nixpkgs.nixlore.dev>
References: <348231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348231/commits/b48989c1dfe970fe521498ef64640d244ebe58d7
X-GitHub-Login: fndov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/nixedit/default.nix | 25 +++++++------------------
 1 file changed, 7 insertions(+), 18 deletions(-)

diff --git a/pkgs/tools/nix/nixedit/default.nix b/pkgs/tools/nix/nixedit/default.nix
index 9c17f756e92b..a737019c5c3d 100644
--- a/pkgs/tools/nix/nixedit/default.nix
+++ b/pkgs/tools/nix/nixedit/default.nix
@@ -13,15 +13,15 @@
   dialog,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "nixedit";
   version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "fndov";
     repo = "nixedit";
-    rev = "75e7bab546c4946cd65079fdcad8bc2ab1550b8f";
-    hash = "sha256-KpqdyE6TqDHCj2zQZw2F66ZmSI93Oy6LxmPa+DXGB1A=";
+    rev = "d5fd24439917b0359529aee7d29da85f20608877";
+    hash = "sha256-Xp7hMDjPuQyBZ535RHq5fI2r9iIeD8uC5LhHB+CB5sA=";
   };
 
   nativeBuildInputs = [
@@ -50,18 +50,7 @@ stdenv.mkDerivation {
 
     # Wrap nixedit to include the necessary dependencies in PATH
     wrapProgram $out/bin/nixedit --prefix PATH : \
-      "${
-        lib.makeBinPath [
-          bash
-          coreutils
-          nix-tree
-          jq
-          micro
-          git
-          fzf
-          dialog
-        ]
-      }"
+      "${lib.makeBinPath buildInputs}"
   '';
 
   doInstallCheck = true;
@@ -74,11 +63,11 @@ stdenv.mkDerivation {
     $out/bin/nixedit --help > /dev/null
   '';
 
-  meta = {
+  meta = with lib; {
     homepage = "https://github.com/fndov/nixedit";
     description = "A NixOS Multipurpose CLI/TUI Utility";
-    license = lib.licenses.gpl3;
+    license = licenses.gpl3;
     mainProgram = "nixedit";
-    maintainers = with lib.maintainers; [ miyu ];
+    maintainers = [ maintainers.miyu ];
   };
 }
