From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] survex: 1.4.3 -> 1.4.11
Date: Mon, 07 Oct 2024 05:24:16 +0000
Message-ID: <347017.patch.1da61cd56255@nixpkgs.nixlore.dev>
In-Reply-To: <347017@nixpkgs.nixlore.dev>
References: <347017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347017/commits/1da61cd562558a86f8ae22f16971090d940605a6
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes fixes for FFmpeg 7.
---
 pkgs/applications/misc/survex/default.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/misc/survex/default.nix b/pkgs/applications/misc/survex/default.nix
index bfb79fd10b93..a74d7e424e88 100644
--- a/pkgs/applications/misc/survex/default.nix
+++ b/pkgs/applications/misc/survex/default.nix
@@ -13,6 +13,7 @@
 , perl
 , pkg-config
 , proj
+, gdal
 , python3
 , wrapGAppsHook3
 , wxGTK32
@@ -20,21 +21,13 @@
 
 stdenv.mkDerivation rec {
   pname = "survex";
-  version = "1.4.3";
+  version = "1.4.11";
 
   src = fetchurl {
     url = "https://survex.com/software/${version}/${pname}-${version}.tar.gz";
-    hash = "sha256-7NtGTe9xNRPEvG9fQ2fC6htQLEMHfqGmBM2ezhi6oNM=";
+    hash = "sha256-Q+86sDfU3zYhRhnnO2rfzwmF3CmWPYcIf2VeQctIZ7Y=";
   };
 
-  patches = [
-    # Fix cavern.tst to work with SOURCE_DATE_EPOCH set
-    (fetchpatch {
-      url = "https://github.com/ojwb/survex/commit/b1200a60be7bdea20ffebbd8bb15386041727fa6.patch";
-      hash = "sha256-OtFjqpU+u8XGy+PAHg2iea++b681p/Kl8YslisBs4sA=";
-    })
-  ];
-
   nativeBuildInputs = [
     perl
     pkg-config
@@ -46,6 +39,7 @@ stdenv.mkDerivation rec {
     ffmpeg
     glib
     proj
+    gdal
     wxGTK32
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
     Carbon
