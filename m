From: "Nadia Holmquist Pedersen" <nadia@nhp.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] melonDS: Update for recent upstream changes
Date: Sun, 11 Aug 2024 03:20:16 +0000
Message-ID: <333827.patch.05de07ee2e0f@nixpkgs.nixlore.dev>
In-Reply-To: <333827@nixpkgs.nixlore.dev>
References: <333827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333827/commits/05de07ee2e0f0b335af2dc4d66f071bc538bb60b
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Added enet dependency
* Remove Darwin-specific installPhase
---
 pkgs/by-name/me/melonDS/package.nix | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/me/melonDS/package.nix b/pkgs/by-name/me/melonDS/package.nix
index f9e6f089bab1..7a839de2860e 100644
--- a/pkgs/by-name/me/melonDS/package.nix
+++ b/pkgs/by-name/me/melonDS/package.nix
@@ -3,6 +3,7 @@
   SDL2,
   cmake,
   extra-cmake-modules,
+  enet,
   fetchFromGitHub,
   libGL,
   libarchive,
@@ -26,13 +27,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "melonDS";
-  version = "0.9.5-unstable-2024-08-05";
+  version = "0.9.5-unstable-2024-08-11";
 
   src = fetchFromGitHub {
     owner = "melonDS-emu";
     repo = "melonDS";
-    rev = "dd386d12a94252364b5e0706ec719c390faf90b8";
-    hash = "sha256-pgTtRNifyziioY+GN4BQFVFHlKKK1Da5XioLUnGRGpQ=";
+    rev = "e290c42360f5f2ae7182c5430234545f3b066876";
+    hash = "sha256-idsUxEsR9MPAY3arH4UNEsB6Cds4yZUaZOilqUQCnDE";
   };
 
   nativeBuildInputs = [
@@ -44,6 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs =
     [
       SDL2
+      enet
       extra-cmake-modules
       libarchive
       libslirp
@@ -74,13 +76,6 @@ stdenv.mkDerivation (finalAttrs: {
       "--prefix DYLD_LIBRARY_PATH : ${lib.makeLibraryPath [ libpcap ]}"
     ];
 
-  installPhase = lib.optionalString stdenv.isDarwin ''
-    runHook preInstall
-    mkdir -p $out/Applications
-    cp -r melonDS.app $out/Applications/
-    runHook postInstall
-  '';
-
   passthru = {
     updateScript = unstableGitUpdater { };
   };
