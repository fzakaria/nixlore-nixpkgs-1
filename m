From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf3_20: remove
Date: Fri, 20 Oct 2023 08:08:51 +0000
Message-ID: <262229.patch.e196f2403954@nixpkgs.nixlore.dev>
In-Reply-To: <262229@nixpkgs.nixlore.dev>
References: <262229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262229/commits/e196f2403954e1ff7c0cf2a34fa289606f95b468
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/protobuf/3.20.nix  |  6 --
 .../libraries/protobuf/generic-v3.nix         | 59 -------------------
 .../onnxconverter-common/default.nix          | 11 +++-
 .../python-modules/skl2onnx/default.nix       |  5 +-
 pkgs/top-level/all-packages.nix               |  3 -
 pkgs/top-level/python-packages.nix            | 13 +---
 6 files changed, 16 insertions(+), 81 deletions(-)
 delete mode 100644 pkgs/development/libraries/protobuf/3.20.nix
 delete mode 100644 pkgs/development/libraries/protobuf/generic-v3.nix

diff --git a/pkgs/development/libraries/protobuf/3.20.nix b/pkgs/development/libraries/protobuf/3.20.nix
deleted file mode 100644
index bae3550f8f05..000000000000
--- a/pkgs/development/libraries/protobuf/3.20.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ callPackage, ... } @ args:
-
-callPackage ./generic-v3.nix ({
-  version = "3.20.3";
-  sha256 = "sha256-u/1Yb8+mnDzc3OwirpGESuhjkuKPgqDAvlgo3uuzbbk=";
-} // args)
diff --git a/pkgs/development/libraries/protobuf/generic-v3.nix b/pkgs/development/libraries/protobuf/generic-v3.nix
deleted file mode 100644
index 9dc7f70c2fe2..000000000000
--- a/pkgs/development/libraries/protobuf/generic-v3.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{ lib, stdenv
-, fetchFromGitHub
-, autoreconfHook, zlib, gtest, buildPackages
-, version, sha256
-, ...
-}:
-
-let
-mkProtobufDerivation = buildProtobuf: stdenv: stdenv.mkDerivation {
-  pname = "protobuf";
-  inherit version;
-
-  # make sure you test also -A pythonPackages.protobuf
-  src = fetchFromGitHub {
-    owner = "protocolbuffers";
-    repo = "protobuf";
-    rev = "v${version}";
-    inherit sha256;
-  };
-
-  postPatch = ''
-    rm -rf gmock
-    cp -r ${gtest.src}/googlemock gmock
-    cp -r ${gtest.src}/googletest googletest
-    chmod -R a+w gmock
-    chmod -R a+w googletest
-    ln -s ../googletest gmock/gtest
-  '' + lib.optionalString stdenv.isDarwin ''
-    substituteInPlace src/google/protobuf/testing/googletest.cc \
-      --replace 'tmpnam(b)' '"'$TMPDIR'/foo"'
-  '';
-
-  nativeBuildInputs = [ autoreconfHook buildPackages.which buildPackages.stdenv.cc buildProtobuf ];
-
-  buildInputs = [ zlib ];
-  configureFlags = lib.optional (buildProtobuf != null) "--with-protoc=${buildProtobuf}/bin/protoc";
-
-  enableParallelBuilding = true;
-
-  doCheck = true;
-
-  dontDisableStatic = true;
-
-  meta = {
-    description = "Google's data interchange format";
-    longDescription =
-      ''Protocol Buffers are a way of encoding structured data in an efficient
-        yet extensible format. Google uses Protocol Buffers for almost all of
-        its internal RPC protocols and file formats.
-      '';
-    homepage = "https://developers.google.com/protocol-buffers/";
-    license = lib.licenses.bsd3;
-    mainProgram = "protoc";
-    platforms = lib.platforms.unix;
-  };
-};
-in mkProtobufDerivation(if (stdenv.buildPlatform != stdenv.hostPlatform)
-                        then (mkProtobufDerivation null buildPackages.stdenv)
-                        else null) stdenv
diff --git a/pkgs/development/python-modules/onnxconverter-common/default.nix b/pkgs/development/python-modules/onnxconverter-common/default.nix
index d45d82da0e3a..fcf56ba60959 100644
--- a/pkgs/development/python-modules/onnxconverter-common/default.nix
+++ b/pkgs/development/python-modules/onnxconverter-common/default.nix
@@ -5,6 +5,7 @@
 , packaging
 , protobuf
 , onnx
+, pythonRelaxDepsHook
 , unittestCheckHook
 , onnxruntime
 }:
@@ -24,9 +25,17 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     numpy
+    onnx
     packaging
     protobuf
-    onnx
+  ];
+
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+  ];
+
+  pythonRelaxDeps = [
+    "protobuf"
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/skl2onnx/default.nix b/pkgs/development/python-modules/skl2onnx/default.nix
index 1698d2de4573..4f220eee1f3e 100644
--- a/pkgs/development/python-modules/skl2onnx/default.nix
+++ b/pkgs/development/python-modules/skl2onnx/default.nix
@@ -35,7 +35,10 @@ buildPythonPackage rec {
     pythonRelaxDepsHook
   ];
 
-  pythonRelaxDeps = [ "scikit-learn" ];
+  pythonRelaxDeps = [
+    "protobuf"
+    "scikit-learn"
+  ];
 
   nativeCheckInputs = [
     onnxruntime
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0bc03be4080d..13ac20dac76c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24600,9 +24600,6 @@ with pkgs;
   protobuf3_21 = callPackage ../development/libraries/protobuf/3.21.nix {
     abseil-cpp = abseil-cpp_202103;
   };
-  protobuf3_20 = callPackage ../development/libraries/protobuf/3.20.nix {
-    abseil-cpp = abseil-cpp_202103;
-  };
 
   protobufc = callPackage ../development/libraries/protobufc { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fdac0dcb5491..f30748050af4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8357,9 +8357,7 @@ self: super: with self; {
         pkgs.abseil-cpp_202301.override { cxxStandard = "14"; };
   };
 
-  onnxconverter-common = callPackage ../development/python-modules/onnxconverter-common {
-    protobuf = protobuf3;
-  };
+  onnxconverter-common = callPackage ../development/python-modules/onnxconverter-common { };
 
   onnxmltools = callPackage ../development/python-modules/onnxmltools { };
 
@@ -9517,11 +9515,6 @@ self: super: with self; {
     inherit (pkgs) protobuf;
   };
 
-  # Protobuf 3.x
-  protobuf3 = callPackage ../development/python-modules/protobuf {
-    protobuf = pkgs.protobuf3_20;
-  };
-
   protobuf3-to-dict = callPackage ../development/python-modules/protobuf3-to-dict { };
 
   proton-client = callPackage ../development/python-modules/proton-client { };
@@ -12854,9 +12847,7 @@ self: super: with self; {
 
   skidl = callPackage ../development/python-modules/skidl { };
 
-  skl2onnx = callPackage ../development/python-modules/skl2onnx {
-    protobuf = protobuf3;
-  };
+  skl2onnx = callPackage ../development/python-modules/skl2onnx { };
 
   sklearn-deap = callPackage ../development/python-modules/sklearn-deap { };
 
