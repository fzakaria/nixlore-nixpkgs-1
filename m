From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spdlog: 1.15.0 -> 1.15.1
Date: Mon, 10 Feb 2025 08:22:15 +0000
Message-ID: <380837.patch.9f60b06f5e7e@nixpkgs.nixlore.dev>
In-Reply-To: <380837@nixpkgs.nixlore.dev>
References: <380837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380837/commits/9f60b06f5e7e27870c1bf75538ac9fdb8bebc31c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/gabime/spdlog/compare/refs/tags/v1.15.0...v1.15.1

Changelog: https://github.com/gabime/spdlog/releases/tag/v1.15.1
---
 pkgs/by-name/sp/spdlog/package.nix | 39 +++++++++++++++++-------------
 1 file changed, 22 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/sp/spdlog/package.nix b/pkgs/by-name/sp/spdlog/package.nix
index 08e906ca66ef..8ed1455206c4 100644
--- a/pkgs/by-name/sp/spdlog/package.nix
+++ b/pkgs/by-name/sp/spdlog/package.nix
@@ -7,20 +7,21 @@
   catch2_3,
   staticBuild ? stdenv.hostPlatform.isStatic,
 
-  # tests
+  # passthru
   bear,
   tiledb,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "spdlog";
   version = "1.15.1";
 
   src = fetchFromGitHub {
     owner = "gabime";
     repo = "spdlog";
-    rev = "v${version}";
-    hash = "sha256-HCpnN28qWreg0NvL6Q9pfSSxOTHgV6glHt6P0FbH/Cw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4QZVCounDbtkP+58fejHGWjquWT3b03b9TNGs45dN7c=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -29,12 +30,12 @@ stdenv.mkDerivation rec {
   propagatedBuildInputs = [ fmt ];
 
   cmakeFlags = [
-    "-DSPDLOG_BUILD_SHARED=${if staticBuild then "OFF" else "ON"}"
-    "-DSPDLOG_BUILD_STATIC=${if staticBuild then "ON" else "OFF"}"
-    "-DSPDLOG_BUILD_EXAMPLE=OFF"
-    "-DSPDLOG_BUILD_BENCH=OFF"
-    "-DSPDLOG_BUILD_TESTS=ON"
-    "-DSPDLOG_FMT_EXTERNAL=ON"
+    (lib.cmakeBool "SPDLOG_BUILD_SHARED" (!staticBuild))
+    (lib.cmakeBool "SPDLOG_BUILD_STATIC" staticBuild)
+    (lib.cmakeBool "SPDLOG_BUILD_EXAMPLE" false)
+    (lib.cmakeBool "SPDLOG_BUILD_BENCH" false)
+    (lib.cmakeBool "SPDLOG_BUILD_TESTS" true)
+    (lib.cmakeBool "SPDLOG_FMT_EXTERNAL" true)
   ];
 
   outputs = [
@@ -55,15 +56,19 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  passthru.tests = {
-    inherit bear tiledb;
+  passthru = {
+    tests = {
+      inherit bear tiledb;
+    };
+    updateScript = nix-update-script { };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Very fast, header only, C++ logging library";
     homepage = "https://github.com/gabime/spdlog";
-    license = licenses.mit;
-    maintainers = with maintainers; [ obadz ];
-    platforms = platforms.all;
+    changelog = "https://github.com/gabime/spdlog/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ obadz ];
+    platforms = lib.platforms.all;
   };
-}
+})
