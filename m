From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dcm2niix: wrap with pigz binary for '-z y' and '-z o' settings
Date: Tue, 09 Jul 2024 14:27:04 +0000
Message-ID: <325863.patch.7c3ad5509095@nixpkgs.nixlore.dev>
In-Reply-To: <325863@nixpkgs.nixlore.dev>
References: <325863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325863/commits/7c3ad5509095cd72dea684efcffa6ad06559d3c4
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dc/dcm2niix/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dc/dcm2niix/package.nix b/pkgs/by-name/dc/dcm2niix/package.nix
index 58f46098e6a0..df563e3d0bcd 100644
--- a/pkgs/by-name/dc/dcm2niix/package.nix
+++ b/pkgs/by-name/dc/dcm2niix/package.nix
@@ -2,13 +2,16 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  makeBinaryWrapper,
   replaceVars,
   cmake,
   openjpeg,
+  pigz,
   yaml-cpp,
   batchVersion ? false,
   withJpegLs ? true,
   withOpenJpeg ? true,
+  withPigz ? true,
   withCloudflareZlib ? true,
 }:
 
@@ -39,7 +42,11 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    makeBinaryWrapper
+  ];
+
   buildInputs =
     lib.optionals batchVersion [ yaml-cpp ]
     ++ lib.optionals withOpenJpeg [
@@ -63,6 +70,10 @@ stdenv.mkDerivation (finalAttrs: {
       "-DZLIB_IMPLEMENTATION=Cloudflare"
     ];
 
+  postInstall = lib.optionalString withPigz ''
+    wrapProgram $out/bin/dcm2niix --prefix PATH : "${lib.makeBinPath [ pigz ]}"
+  '';
+
   meta = {
     description = "DICOM to NIfTI converter";
     mainProgram = "dcm2niix";
