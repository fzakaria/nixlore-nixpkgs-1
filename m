From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libe57format: 2.2.0 -> 3.1.1, disable tests, fix bash syntax
Date: Fri, 05 Jan 2024 21:47:47 +0000
Message-ID: <279020.patch.a424cfea9e8f@nixpkgs.nixlore.dev>
In-Reply-To: <279020@nixpkgs.nixlore.dev>
References: <279020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279020/commits/a424cfea9e8fb473bb29d8e66f0f7ffa9d7a0c68
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libe57format/default.nix         | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/libe57format/default.nix b/pkgs/development/libraries/libe57format/default.nix
index fe5558681fff..0093dc8c0189 100644
--- a/pkgs/development/libraries/libe57format/default.nix
+++ b/pkgs/development/libraries/libe57format/default.nix
@@ -1,7 +1,6 @@
 {
   lib, stdenv,
   cmake,
-  fetchpatch,
   fetchFromGitHub,
   boost,
   xercesc,
@@ -10,23 +9,15 @@
 
 stdenv.mkDerivation rec {
   pname = "libe57format";
-  version = "2.2.0";
+  version = "3.1.1";
 
   src = fetchFromGitHub {
     owner = "asmaloney";
     repo = "libE57Format";
     rev = "v${version}";
-    sha256 = "15l23spjvak5h3n7aj3ggy0c3cwcg8mvnc9jlbd9yc2ra43bx7bp";
+    sha256 = "sha256-CiPN9o7Yw+m2DchzQ7W2yLWY/0p3PorqhMQNtYvHii8=";
   };
 
-  patches = [
-    # gcc11 header fix
-    (fetchpatch {
-      url = "https://github.com/asmaloney/libE57Format/commit/13f6a16394ce3eb50ea4cd21f31f77f53294e8d0.patch";
-      sha256 = "sha256-4vVhKrCxnWO106DSAk+xxo4uk6zC89m9VQAPaDJ8Ed4=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
   ];
@@ -42,6 +33,9 @@ stdenv.mkDerivation rec {
     xercesc
   ];
 
+  # Requires vendored gtest + another external repo for test data
+  cmakeFlags = ["-DE57_BUILD_TEST=0"];
+
   # The build system by default builds ONLY static libraries, and with
   # `-DE57_BUILD_SHARED=ON` builds ONLY shared libraries, see:
   #     https://github.com/asmaloney/libE57Format/issues/48
@@ -54,7 +48,7 @@ stdenv.mkDerivation rec {
     g++ -Wl,--no-undefined -shared -o libE57FormatShared.so -L. -Wl,-whole-archive -lE57Format -Wl,-no-whole-archive -lxerces-c
     mv libE57FormatShared.so libE57Format.so
 
-    if [ "$dontDisableStatic" -ne "1" ]; then
+    if [ "$dontDisableStatic" != "1" ]; then
       rm libE57Format.a
     fi
   '';
