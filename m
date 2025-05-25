From: "Raf Gemmail" <rafiq@dreamthought.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matrix-brandy: 1.23.3 -> 1.23.5, add updateScript
Date: Sun, 25 May 2025 01:24:09 +0000
Message-ID: <410681.patch.0e1d8e94b0ce@nixpkgs.nixlore.dev>
In-Reply-To: <410681@nixpkgs.nixlore.dev>
References: <410681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410681/commits/0e1d8e94b0ce934457d515bfec3666cf486efb8d
X-GitHub-Login: fiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matrix-brandy/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-brandy/package.nix b/pkgs/by-name/ma/matrix-brandy/package.nix
index bf9d518783c3..de9247c2fa20 100644
--- a/pkgs/by-name/ma/matrix-brandy/package.nix
+++ b/pkgs/by-name/ma/matrix-brandy/package.nix
@@ -3,18 +3,19 @@
   stdenv,
   fetchFromGitHub,
   libX11,
+  nix-update-script,
   SDL,
 }:
 
 stdenv.mkDerivation rec {
   pname = "matrix-brandy";
-  version = "1.23.3";
+  version = "1.23.5";
 
   src = fetchFromGitHub {
     owner = "stardot";
     repo = "MatrixBrandy";
     rev = "V${version}";
-    hash = "sha256-jw5SxCQ2flvCjO/JO3BHpnpt31wBsBxDkVH7uwVxTS0=";
+    hash = "sha256-sMgYgV4/vV1x5xSICXRpW6K8uCdVlJrS7iEg6XzQRo8=";
   };
 
   buildInputs = [
@@ -27,6 +28,8 @@ stdenv.mkDerivation rec {
     cp brandy $out/bin
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     homepage = "http://brandy.matrixnetwork.co.uk/";
     description = "Matrix Brandy BASIC VI for Linux, Windows, MacOSX";
