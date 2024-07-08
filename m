From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vgm2x: 0.0.0-unstable-2023-08-27 -> 0-unstable-2024-06-18
Date: Mon, 08 Jul 2024 10:18:55 +0000
Message-ID: <325500.patch.f90cdb6f372f@nixpkgs.nixlore.dev>
In-Reply-To: <325500@nixpkgs.nixlore.dev>
References: <325500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325500/commits/f90cdb6f372fe7b4c4957d2c00d5ec5925e5d67d
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vg/vgm2x/package.nix | 27 +++++++++++++++++----------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/vg/vgm2x/package.nix b/pkgs/by-name/vg/vgm2x/package.nix
index ff2fa28e7be7..fab28fb2d550 100644
--- a/pkgs/by-name/vg/vgm2x/package.nix
+++ b/pkgs/by-name/vg/vgm2x/package.nix
@@ -2,32 +2,39 @@
 , lib
 , fetchFromGitHub
 , unstableGitUpdater
-, libfmvoice
-, zlib
+, libarchive
+, libzip
+, pkg-config
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vgm2x";
-  version = "0.0.0-unstable-2023-08-27";
+  version = "0-unstable-2024-06-18";
 
   src = fetchFromGitHub {
     owner = "vampirefrog";
     repo = "vgm2x";
-    rev = "5128055ab2b356e173b53e2afd31202a59505a39";
-    hash = "sha256-DwDcSUdfOsDlajYtzg5xM5P9QPOqLp8b0sEpE18kfzA=";
+    rev = "1c379d74d2365d4478abe25a12572f357d35d576";
+    fetchSubmodules = true;
+    hash = "sha256-lWyOyaV9dDrvGfmCE7m5M8DsxcB8bzJ35Amj3DAOVeA=";
   };
 
   postPatch = ''
-    rmdir libfmvoice
-    cp --no-preserve=all -r ${libfmvoice.src} libfmvoice
+    substituteInPlace Makefile \
+      --replace-fail 'pkg-config' "$PKG_CONFIG"
   '';
 
   strictDeps = true;
 
   enableParallelBuilding = true;
 
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
   buildInputs = [
-    zlib
+    libarchive
+    libzip
   ];
 
   buildFlags = [
@@ -37,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    install -Dm755 vgm2opm $out/bin/vgm2opm
+    install -Dm755 vgm2x $out/bin/vgm2x
 
     runHook postInstall
   '';
@@ -50,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "VGM file extraction tools";
     homepage = "https://github.com/vampirefrog/vgm2x";
     license = licenses.gpl3Only;
-    mainProgram = "vgm2opm";
+    mainProgram = "vgm2x";
     maintainers = with maintainers; [ OPNA2608 ];
     platforms = platforms.all;
   };
