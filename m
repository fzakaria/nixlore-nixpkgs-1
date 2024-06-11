From: "Ben Brown" <ben@demerara.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] j4-dmenu-desktop: unstable-2023-09-12 -> 3.2
Date: Tue, 11 Jun 2024 13:32:42 +0000
Message-ID: <319066.patch.eed2ee05062c@nixpkgs.nixlore.dev>
In-Reply-To: <319066@nixpkgs.nixlore.dev>
References: <319066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319066/commits/eed2ee05062ca076a51118cd2b57f9937eafec8f
X-GitHub-Login: benjamb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/j4/j4-dmenu-desktop/package.nix | 28 +++++++++++++-------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/j4/j4-dmenu-desktop/package.nix b/pkgs/by-name/j4/j4-dmenu-desktop/package.nix
index 9a50ac48740b..7d6fcbaf1f59 100644
--- a/pkgs/by-name/j4/j4-dmenu-desktop/package.nix
+++ b/pkgs/by-name/j4/j4-dmenu-desktop/package.nix
@@ -1,14 +1,14 @@
-{ lib, stdenv, fetchFromGitHub, cmake, dmenu }:
+{ lib, stdenv, fetchFromGitHub, meson, ninja, pkg-config, dmenu, fmt, spdlog }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "j4-dmenu-desktop";
-  version = "unstable-2023-09-12";
+  version = "3.2";
 
   src = fetchFromGitHub {
     owner = "enkore";
     repo = "j4-dmenu-desktop";
-    rev = "7e3fd045482a8ea70619e422975b52feabc75175";
-    hash = "sha256-8PmfzQkHlEdMbrcQO0bPruP3jaKEcr/17x0/Z7Jedh0=";
+    rev = "r${finalAttrs.version}";
+    hash = "sha256-Yrn6d2x9xOSV5FK0YP/mfD6BG9DeWlWobVafEzVYVJY=";
   };
 
   postPatch = ''
@@ -16,12 +16,22 @@ stdenv.mkDerivation (finalAttrs: {
         --replace "dmenu -i" "${lib.getExe dmenu} -i"
   '';
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    fmt
+    spdlog
+  ];
 
-  # tests are fetching an external git repository
-  cmakeFlags = [
-    "-DWITH_TESTS=OFF"
-    "-DWITH_GIT_CATCH=OFF"
+  mesonFlags = [
+    # Disable unit tests.
+    "-Denable-tests=false"
+    # Copy pre-generated shell completions.
+    "-Dgenerate-shell-completions=disabled"
   ];
 
   meta = with lib; {
