From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_osmium-tool:_1.16.0_=E2=86=92_1.17.0?=
Date: Tue, 14 Jan 2025 14:50:09 +0000
Message-ID: <373753.patch.e642c8ca2543@nixpkgs.nixlore.dev>
In-Reply-To: <373753@nixpkgs.nixlore.dev>
References: <373753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373753/commits/e642c8ca2543b0931a603e3c64959cd3d8d17a91
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osmium-tool/package.nix | 38 +++++++------------------
 1 file changed, 11 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/os/osmium-tool/package.nix b/pkgs/by-name/os/osmium-tool/package.nix
index bc5def65c441..c7f2f06ad373 100644
--- a/pkgs/by-name/os/osmium-tool/package.nix
+++ b/pkgs/by-name/os/osmium-tool/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   installShellFiles,
   pandoc,
@@ -11,38 +10,22 @@
   expat,
   libosmium,
   lz4,
+  nlohmann_json,
   protozero,
   zlib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "osmium-tool";
-  version = "1.16.0";
+  version = "1.17.0";
 
   src = fetchFromGitHub {
     owner = "osmcode";
     repo = "osmium-tool";
-    rev = "v${version}";
-    sha256 = "sha256-DObqbzdPA4RlrlcZhqA0MQtWBE+D6GRD1pd9U4DARIk=";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-l6C2DGGKcbMUkKDruM8QzpriqFMvDnsi4OE99a2EzhA=";
   };
 
-  patches = [
-    # Work around https://github.com/osmcode/osmium-tool/issues/276
-    # by applying changes from https://github.com/Tencent/rapidjson/pull/719
-    (fetchpatch {
-      url = "https://github.com/Tencent/rapidjson/commit/3b2441b87f99ab65f37b141a7b548ebadb607b96.patch";
-      hash = "sha256-Edmq+hdJQFQ4hT3Oz1cv5gX95qQxPLD4aY8QMTonDe8=";
-    })
-    (fetchpatch {
-      url = "https://github.com/Tencent/rapidjson/commit/862c39be371278a45a88d4d1d75164be57bb7e2d.patch";
-      hash = "sha256-V5zbq/THUY75p1RdEPKJK2NVnxbZs07MMwJBAH7nAMg=";
-    })
-    (fetchpatch {
-      url = "https://github.com/osmcode/osmium-tool/commit/1c62771a62f260b07c1b9a52338a24a978dcd967.patch";
-      hash = "sha256-/2HUu4tLRZzoCcGVEM61gE4RjiA2XGalr9OnhCUhKj8=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     installShellFiles
@@ -55,6 +38,7 @@ stdenv.mkDerivation rec {
     expat
     libosmium
     lz4
+    nlohmann_json
     protozero
     zlib
   ];
@@ -65,16 +49,16 @@ stdenv.mkDerivation rec {
     installShellCompletion --zsh ../zsh_completion/_osmium
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Multipurpose command line tool for working with OpenStreetMap data based on the Osmium library";
     homepage = "https://osmcode.org/osmium-tool/";
-    changelog = "https://github.com/osmcode/osmium-tool/blob/v${version}/CHANGELOG.md";
-    license = with licenses; [
+    changelog = "https://github.com/osmcode/osmium-tool/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = with lib.licenses; [
       gpl3Plus
       mit
       bsd3
     ];
-    maintainers = with maintainers; teams.geospatial.members ++ [ das-g ];
+    maintainers = lib.teams.geospatial.members ++ (with lib.maintainers; [ das-g ]);
     mainProgram = "osmium";
   };
-}
+})
