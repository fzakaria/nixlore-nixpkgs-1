From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] protobuf3_20: remove
Date: Mon, 12 Aug 2024 05:49:44 +0000
Message-ID: <334067.patch.2cc1c9efd81e@nixpkgs.nixlore.dev>
In-Reply-To: <334067@nixpkgs.nixlore.dev>
References: <334067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334067/commits/2cc1c9efd81ef0411bf00f932773a40c36c07504
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/protobuf/3.20.nix  |  6 --
 .../libraries/protobuf/generic-v3.nix         | 59 -------------------
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 69 deletions(-)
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
index cfcaa5551526..000000000000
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
-  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3cba16c1aa9f..9703615b752e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22792,9 +22792,6 @@ with pkgs;
       protobuf_21 = callPackage ../development/libraries/protobuf/21.nix {
         abseil-cpp = abseil-cpp_202103;
       };
-      protobuf3_20 = callPackage ../development/libraries/protobuf/3.20.nix {
-        abseil-cpp = abseil-cpp_202103;
-      };
     })
     protobuf_28
     protobuf_27
@@ -22803,7 +22800,6 @@ with pkgs;
     protobuf_24
     protobuf_23
     protobuf_21
-    protobuf3_20
     ;
 
   protobufc = callPackage ../development/libraries/protobufc { };
