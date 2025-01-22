From: "oddlama" <oddlama@oddlama.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireshark: enable building stratoshark
Date: Wed, 22 Jan 2025 22:18:40 +0000
Message-ID: <375946.patch.42aafa3662a6@nixpkgs.nixlore.dev>
In-Reply-To: <375946@nixpkgs.nixlore.dev>
References: <375946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375946/commits/42aafa3662a6ce464224e6299775cc1025c3795a
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/sniffers/wireshark/default.nix        | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/sniffers/wireshark/default.nix b/pkgs/applications/networking/sniffers/wireshark/default.nix
index fd61993b5543..f72e1720b3c1 100644
--- a/pkgs/applications/networking/sniffers/wireshark/default.nix
+++ b/pkgs/applications/networking/sniffers/wireshark/default.nix
@@ -48,6 +48,7 @@
   zlib-ng,
   zstd,
 
+  withStratoshark ? true,
   withQt ? true,
   qt6 ? null,
 }:
@@ -55,10 +56,11 @@ let
   isAppBundle = withQt && stdenv.hostPlatform.isDarwin;
 in
 assert withQt -> qt6 != null;
+assert withStratoshark -> withQt;
 
 stdenv.mkDerivation rec {
   pname = "wireshark-${if withQt then "qt" else "cli"}";
-  version = "4.4.3";
+  version = "ssv0.9.0";
 
   outputs = [
     "out"
@@ -68,8 +70,8 @@ stdenv.mkDerivation rec {
   src = fetchFromGitLab {
     repo = "wireshark";
     owner = "wireshark";
-    rev = "v${version}";
-    hash = "sha256-QTDOwJXo9+A2J/uXdyTtK5D5DVYLUAaUKT8desQGvd4=";
+    tag = "${version}";
+    hash = "sha256-P2Bx/GoV2l7iPLlh0WzKRPAUxSiWfG7pkMRGfSdDXBU=";
   };
 
   patches = [
@@ -158,6 +160,10 @@ stdenv.mkDerivation rec {
   cmakeFlags =
     [
       "-DBUILD_wireshark=${if withQt then "ON" else "OFF"}"
+      "-DBUILD_stratoshark=${if withStratoshark then "ON" else "OFF"}"
+      "-DBUILD_falcodump=${if withStratoshark then "ON" else "OFF"}"
+      "-DBUILD_sshdig=${if withStratoshark then "ON" else "OFF"}"
+      "-DENABLE_WERROR=OFF" # FIXME: Required on ssv0.9.0, please check if we can remove this later
       # Fix `extcap` and `plugins` paths. See https://bugs.wireshark.org/bugzilla/show_bug.cgi?id=16444
       "-DCMAKE_INSTALL_LIBDIR=lib"
       "-DENABLE_APPLICATION_BUNDLE=${if isAppBundle then "ON" else "OFF"}"
