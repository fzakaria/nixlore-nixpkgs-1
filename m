From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] magic-enum: 0.9.6 -> 0.9.7
Date: Thu, 19 Dec 2024 06:49:43 +0000
Message-ID: <366438.patch.3adc16211c77@nixpkgs.nixlore.dev>
In-Reply-To: <366438@nixpkgs.nixlore.dev>
References: <366438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366438/commits/3adc16211c77a4a53d65ef1170dcfeda6e0c408a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Neargye/magic_enum/compare/refs/tags/v0.9.6...v0.9.7

Changelog: https://github.com/Neargye/magic_enum/releases/tag/v0.9.7
---
 pkgs/by-name/ma/magic-enum/package.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ma/magic-enum/package.nix b/pkgs/by-name/ma/magic-enum/package.nix
index 0b9ffcd9dae5..c4bae5ef975f 100644
--- a/pkgs/by-name/ma/magic-enum/package.nix
+++ b/pkgs/by-name/ma/magic-enum/package.nix
@@ -4,17 +4,16 @@
   stdenv,
   cmake,
   nix-update-script,
-  testers,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "magic-enum";
-  version = "0.9.6";
+  version = "0.9.7";
 
   src = fetchFromGitHub {
     owner = "Neargye";
     repo = "magic_enum";
-    tag = "v${version}";
-    hash = "sha256-1pO9FWd0InXqg8+lwRF3YNFTAeVLjqoI9v15LjWxnZY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-P6fl/dcGOSE1lTJwZlimbvsTPelHwdQdZr18H4Zji20=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -23,8 +22,8 @@ stdenv.mkDerivation rec {
     # the cmake package does not handle absolute CMAKE_INSTALL_INCLUDEDIR correctly
     # (setting it to an absolute path causes include files to go to $out/$out/include,
     #  because the absolute path is interpreted with root at $out).
-    "-DCMAKE_INSTALL_INCLUDEDIR=include"
-    "-DCMAKE_INSTALL_LIBDIR=lib"
+    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
   ];
 
   passthru = {
@@ -34,8 +33,8 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Static reflection for enums (to string, from string, iteration) for modern C++";
     homepage = "https://github.com/Neargye/magic_enum";
-    changelog = "https://github.com/Neargye/magic_enum/releases/tag/v${version}";
+    changelog = "https://github.com/Neargye/magic_enum/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ Alper-Celik ];
   };
-}
+})
