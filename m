From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] libpulsar: pin asio or boost version
Date: Fri, 06 Jun 2025 09:54:16 +0000
Message-ID: <414478.patch.8f71b2636634@nixpkgs.nixlore.dev>
In-Reply-To: <414478@nixpkgs.nixlore.dev>
References: <414478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414478/commits/8f71b2636634f4be78d3e14577e3bf590c3ef34c
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To fix build after io_service removal in asio (as well as boost::asio)
---
 .../libraries/libpulsar/default.nix           | 54 +++++++++----------
 1 file changed, 24 insertions(+), 30 deletions(-)

diff --git a/pkgs/development/libraries/libpulsar/default.nix b/pkgs/development/libraries/libpulsar/default.nix
index a6c7f0ec37a4..d9761c457462 100644
--- a/pkgs/development/libraries/libpulsar/default.nix
+++ b/pkgs/development/libraries/libpulsar/default.nix
@@ -1,8 +1,9 @@
 {
   lib,
   asioSupport ? true,
-  asio,
+  asio_1_32_0,
   boost,
+  boost186,
   log4cxxSupport ? false,
   log4cxx,
   snappySupport ? false,
@@ -23,30 +24,6 @@
   stdenv,
 }:
 
-let
-  /*
-    Check if null or false
-    Example:
-    let result = enableFeature null
-    => "OFF"
-    let result = enableFeature false
-    => "OFF"
-    let result = enableFeature «derivation»
-    => "ON"
-  */
-  enableCmakeFeature = p: if (p == null || p == false) then "OFF" else "ON";
-
-  defaultOptionals = [
-    protobuf
-  ]
-  ++ lib.optional snappySupport snappy.dev
-  ++ lib.optional zlibSupport zlib
-  ++ lib.optional zstdSupport zstd
-  ++ lib.optional log4cxxSupport log4cxx
-  ++ lib.optional asioSupport asio
-  ++ lib.optional (!asioSupport) boost;
-
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libpulsar";
   version = "3.7.2";
@@ -61,21 +38,38 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
+    protobuf # protoc
   ]
-  ++ defaultOptionals
   ++ lib.optional gtestSupport gtest.dev;
 
   buildInputs = [
     jsoncpp
     openssl
     curl
+    protobuf
+  ]
+  ++ lib.optional snappySupport snappy.dev
+  ++ lib.optional zlibSupport zlib
+  ++ lib.optional zstdSupport zstd
+  ++ lib.optional log4cxxSupport log4cxx
+  ++ lib.optionals asioSupport [
+    # io_service was removed in 1.33.0
+    asio_1_32_0
+    boost
   ]
-  ++ defaultOptionals;
+  ++ lib.optionals (!asioSupport) [
+    # io_service was removed in 1.87.0
+    boost186
+  ];
+
+  strictDeps = true;
 
   cmakeFlags = [
-    "-DBUILD_TESTS=${enableCmakeFeature gtestSupport}"
-    "-DUSE_LOG4CXX=${enableCmakeFeature log4cxxSupport}"
-    "-DUSE_ASIO=${enableCmakeFeature asioSupport}"
+    (lib.cmakeBool "BUILD_TESTS" gtestSupport)
+    (lib.cmakeBool "USE_LOG4CXX" log4cxxSupport)
+    # We enable USE_ASIO here so at least we can
+    # have newer boost minus boost::asio
+    (lib.cmakeBool "USE_ASIO" asioSupport)
   ];
 
   doInstallCheck = true;
