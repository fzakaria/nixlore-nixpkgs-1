From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] the-legend-of-edgar: 1.36-unstable-2023-07-11 -> 1.37
Date: Mon, 13 Jan 2025 22:31:59 +0000
Message-ID: <373578.patch.86758397f8b5@nixpkgs.nixlore.dev>
In-Reply-To: <373578@nixpkgs.nixlore.dev>
References: <373578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373578/commits/86758397f8b5f6a87e9042da857113e9593fb7e0
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/riksweeney/edgar/releases/tag/1.37
---
 .../th/the-legend-of-edgar/package.nix        | 20 +++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/th/the-legend-of-edgar/package.nix b/pkgs/by-name/th/the-legend-of-edgar/package.nix
index a068cc6ea1fd..d01766fcf98c 100644
--- a/pkgs/by-name/th/the-legend-of-edgar/package.nix
+++ b/pkgs/by-name/th/the-legend-of-edgar/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   SDL2,
   SDL2_image,
   SDL2_mixer,
@@ -14,15 +15,24 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "the-legend-of-edgar";
-  version = "1.36-unstable-2023-07-11";
+  version = "1.37";
 
   src = fetchFromGitHub {
     owner = "riksweeney";
     repo = "edgar";
-    rev = "8344b385b65e8226455c7e88bd5aca57caa3c520";
-    hash = "sha256-dOLKMsyQkVZ7gBiURfr/tFbu3xSqei8A/M2HSZgAFnI=";
+    rev = finalAttrs.version;
+    hash = "sha256-hhzDNnoQCwHOwknABTz4a9AQ7MkU9vayi2tZvJtK1PQ=";
   };
 
+  patches = [
+    # Fix _FORTIFY_SOURCE startup crash:
+    #   https://github.com/riksweeney/edgar/pull/67
+    (fetchpatch {
+      url = "https://github.com/riksweeney/edgar/commit/cec80a04d765fd2f6563d1cf060ad5000f9efe0a.patch";
+      hash = "sha256-RJpIt7M3c989nXkWRTY+dIUGqqttyTTGx8s5u/iTWX4=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     gettext
@@ -46,9 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     "BIN_DIR=${placeholder "out"}/bin/"
   ];
 
-  hardeningDisable = [
-    "fortify"
-  ];
+  enableParallelBuilding = true;
 
   meta = {
     homepage = "https://www.parallelrealities.co.uk/games/edgar";
