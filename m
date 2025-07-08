From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] seafile-shared: fix python3.13 compat
Date: Tue, 08 Jul 2025 06:27:37 +0000
Message-ID: <423411.patch.e3de95bed554@nixpkgs.nixlore.dev>
In-Reply-To: <423411@nixpkgs.nixlore.dev>
References: <423411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423411/commits/e3de95bed55427730e57392cd38977482ac02267
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix "error: future-1.0.0 not supported for interpreter python3.13"

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
(cherry picked from commit 1ee18e30b43903a71b066df0922d2d011b859237)
---
 pkgs/by-name/se/seafile-shared/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/se/seafile-shared/package.nix b/pkgs/by-name/se/seafile-shared/package.nix
index 2fb2891eecd5..84a4844cf4e3 100644
--- a/pkgs/by-name/se/seafile-shared/package.nix
+++ b/pkgs/by-name/se/seafile-shared/package.nix
@@ -25,6 +25,10 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-IpRCgPxYy1El4EEvVEfzAlbxP/osQUb7pCP3/BhkecU=";
   };
 
+  postPatch = ''
+    substituteInPlace scripts/breakpad.py --replace-fail "from __future__ import print_function" ""
+  '';
+
   nativeBuildInputs = [
     libwebsockets
     autoreconfHook
@@ -48,7 +52,6 @@ stdenv.mkDerivation rec {
   ];
 
   pythonPath = with python3.pkgs; [
-    future
     pysearpc
   ];
 
@@ -56,12 +59,12 @@ stdenv.mkDerivation rec {
     wrapPythonPrograms
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/haiwen/seafile";
     description = "Shared components of Seafile: seafile-daemon, libseafile, libseafile python bindings, manuals, and icons";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
       schmittlauch
     ];
   };
