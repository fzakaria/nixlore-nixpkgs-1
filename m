From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_h3:_4.1.0_=E2=86=92_4.2.0?=
Date: Sat, 08 Feb 2025 14:59:42 +0000
Message-ID: <380382.patch.7aa159d169c7@nixpkgs.nixlore.dev>
In-Reply-To: <380382@nixpkgs.nixlore.dev>
References: <380382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380382/commits/7aa159d169c7238a072b85b95d0b053ff8648996
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/h3/default.nix | 30 ++++++++++++++--------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/misc/h3/default.nix b/pkgs/development/misc/h3/default.nix
index 4f3b2041d666..8f73097b3085 100644
--- a/pkgs/development/misc/h3/default.nix
+++ b/pkgs/development/misc/h3/default.nix
@@ -9,14 +9,14 @@
 let
   generic =
     { version, hash }:
-    stdenv.mkDerivation rec {
+    stdenv.mkDerivation {
       inherit version;
       pname = "h3";
 
       src = fetchFromGitHub {
         owner = "uber";
         repo = "h3";
-        rev = "v${version}";
+        tag = "v${version}";
         inherit hash;
       };
 
@@ -28,23 +28,23 @@ let
       nativeBuildInputs = [ cmake ];
 
       cmakeFlags = [
-        "-DBUILD_SHARED_LIBS=ON"
-        "-DBUILD_BENCHMARKS=OFF"
-        "-DBUILD_FUZZERS=OFF"
-        "-DBUILD_GENERATORS=OFF"
-        "-DENABLE_COVERAGE=OFF"
-        "-DENABLE_FORMAT=OFF"
-        "-DENABLE_LINTING=OFF"
+        (lib.cmakeBool "BUILD_SHARED_LIBS" true)
+        (lib.cmakeBool "BUILD_BENCHMARKS" false)
+        (lib.cmakeBool "BUILD_FUZZERS" false)
+        (lib.cmakeBool "BUILD_GENERATORS" false)
+        (lib.cmakeBool "ENABLE_COVERAGE" false)
+        (lib.cmakeBool "ENABLE_FORMAT" false)
+        (lib.cmakeBool "ENABLE_LINTING" false)
         (lib.cmakeBool "BUILD_FILTERS" withFilters)
       ];
 
-      meta = with lib; {
+      meta = {
         homepage = "https://h3geo.org/";
         description = "Hexagonal hierarchical geospatial indexing system";
-        license = licenses.asl20;
+        license = lib.licenses.asl20;
         changelog = "https://github.com/uber/h3/raw/v${version}/CHANGELOG.md";
-        platforms = platforms.all;
-        maintainers = with maintainers; [ kalbasit ];
+        platforms = lib.platforms.all;
+        maintainers = with lib.maintainers; [ kalbasit ];
       };
     };
 in
@@ -55,7 +55,7 @@ in
   };
 
   h3_4 = generic {
-    version = "4.1.0";
-    hash = "sha256-7qyN73T8XDwZLgMZld7wwShUwoLEi/2gN2oiZX8n5nQ=";
+    version = "4.2.0";
+    hash = "sha256-SzuxoYjsXCLhlAhQS7JoKvH8C3vquXttf58d4LnkeVM=";
   };
 }
