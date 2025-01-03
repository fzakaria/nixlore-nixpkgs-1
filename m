From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grpc: move to pkgs/by-name
Date: Fri, 03 Jan 2025 17:11:18 +0000
Message-ID: <370670.patch.c2525c85faca@nixpkgs.nixlore.dev>
In-Reply-To: <370670@nixpkgs.nixlore.dev>
References: <370670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370670/commits/c2525c85faca142c7cc49b4a163334aa92daac11
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gr/grpc/dynamic-lookup-darwin.patch       |  11 ++
 pkgs/by-name/gr/grpc/package.nix              | 123 ++++++++++++++++++
 pkgs/development/libraries/grpc/default.nix   | 123 ------------------
 .../grpc/dynamic-lookup-darwin.patch          |  11 --
 pkgs/top-level/all-packages.nix               |   4 +-
 5 files changed, 136 insertions(+), 136 deletions(-)
 create mode 100644 pkgs/by-name/gr/grpc/dynamic-lookup-darwin.patch
 create mode 100644 pkgs/by-name/gr/grpc/package.nix
 delete mode 100644 pkgs/development/libraries/grpc/default.nix
 delete mode 100644 pkgs/development/libraries/grpc/dynamic-lookup-darwin.patch

diff --git a/pkgs/by-name/gr/grpc/dynamic-lookup-darwin.patch b/pkgs/by-name/gr/grpc/dynamic-lookup-darwin.patch
new file mode 100644
index 000000000000..d72ffcc72190
--- /dev/null
+++ b/pkgs/by-name/gr/grpc/dynamic-lookup-darwin.patch
@@ -0,0 +1,11 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 053b9e3784..0979b504da 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -38083,3 +38083,6 @@ generate_pkgconfig(
+   "-lgrpcpp_otel_plugin"
+   "-laddress_sorting -lupb_textformat_lib -lupb_json_lib -lupb_wire_lib -lupb_message_lib -lutf8_range_lib -lupb_mini_descriptor_lib -lupb_mem_lib -lupb_base_lib"
+   "grpcpp_otel_plugin.pc")
++
++target_link_options(upb_textformat_lib PRIVATE -Wl,-undefined,dynamic_lookup)
++target_link_options(upb_json_lib PRIVATE -Wl,-undefined,dynamic_lookup)
diff --git a/pkgs/by-name/gr/grpc/package.nix b/pkgs/by-name/gr/grpc/package.nix
new file mode 100644
index 000000000000..74fe412380b2
--- /dev/null
+++ b/pkgs/by-name/gr/grpc/package.nix
@@ -0,0 +1,123 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchpatch
+, buildPackages
+, cmake
+, zlib
+, c-ares
+, pkg-config
+, re2
+, openssl
+, protobuf
+, grpc
+, abseil-cpp
+, libnsl
+
+# tests
+, python3
+, arrow-cpp
+}:
+
+# This package should be updated together with all related python grpc packages
+# to ensure compatibility.
+# nixpkgs-update: no auto update
+stdenv.mkDerivation rec {
+  pname = "grpc";
+  version = "1.68.1"; # N.B: if you change this, please update:
+    # pythonPackages.grpcio
+    # pythonPackages.grpcio-channelz
+    # pythonPackages.grpcio-health-checking
+    # pythonPackages.grpcio-reflection
+    # pythonPackages.grpcio-status
+    # pythonPackages.grpcio-testing
+    # pythonPackages.grpcio-tools
+
+  src = fetchFromGitHub {
+    owner = "grpc";
+    repo = "grpc";
+    rev = "v${version}";
+    hash = "sha256-Rp+vg90biF6XXa4rVaLPWMjmWYut9XmBPgxQDTnltzk=";
+    fetchSubmodules = true;
+  };
+
+  patches = [
+    (fetchpatch {
+      # armv6l support, https://github.com/grpc/grpc/pull/21341
+      name = "grpc-link-libatomic.patch";
+      url = "https://github.com/lopsided98/grpc/commit/a9b917666234f5665c347123d699055d8c2537b2.patch";
+      hash = "sha256-Lm0GQsz/UjBbXXEE14lT0dcRzVmCKycrlrdBJj+KLu8=";
+    })
+    # fix build of 1.63.0 and newer on darwin: https://github.com/grpc/grpc/issues/36654
+  ] ++ (lib.optional stdenv.hostPlatform.isDarwin ./dynamic-lookup-darwin.patch);
+
+  nativeBuildInputs = [ cmake pkg-config ]
+    ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) grpc;
+  propagatedBuildInputs = [ c-ares re2 zlib abseil-cpp ];
+  buildInputs = [ openssl protobuf ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ libnsl ];
+
+  cmakeFlags = [
+    "-DgRPC_ZLIB_PROVIDER=package"
+    "-DgRPC_CARES_PROVIDER=package"
+    "-DgRPC_RE2_PROVIDER=package"
+    "-DgRPC_SSL_PROVIDER=package"
+    "-DgRPC_PROTOBUF_PROVIDER=package"
+    "-DgRPC_ABSL_PROVIDER=package"
+    "-DBUILD_SHARED_LIBS=ON"
+  ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    "-D_gRPC_PROTOBUF_PROTOC_EXECUTABLE=${buildPackages.protobuf}/bin/protoc"
+    "-D_gRPC_CPP_PLUGIN=${buildPackages.grpc}/bin/grpc_cpp_plugin"
+  ]
+  # The build scaffold defaults to c++14 on darwin, even when the compiler uses
+  # a more recent c++ version by default [1]. However, downgrades are
+  # problematic, because the compatibility types in abseil will have different
+  # interface definitions than the ones used for building abseil itself.
+  # [1] https://github.com/grpc/grpc/blob/v1.57.0/CMakeLists.txt#L239-L243
+  ++ (let
+    defaultCxxIsOlderThan17 =
+      (stdenv.cc.isClang && lib.versionAtLeast stdenv.cc.cc.version "16.0")
+       || (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.cc.version "11.0");
+    in lib.optionals (stdenv.hostPlatform.isDarwin && defaultCxxIsOlderThan17)
+  [
+    "-DCMAKE_CXX_STANDARD=17"
+  ]);
+
+  # CMake creates a build directory by default, this conflicts with the
+  # basel BUILD file on case-insensitive filesystems.
+  preConfigure = ''
+    rm -vf BUILD
+  '';
+
+  # When natively compiling, grpc_cpp_plugin is executed from the build directory,
+  # needing to load dynamic libraries from the build directory, so we set
+  # LD_LIBRARY_PATH to enable this. When cross compiling we need to avoid this,
+  # since it can cause the grpc_cpp_plugin executable from buildPackages to
+  # crash if build and host architecture are compatible (e. g. pkgsLLVM).
+  preBuild = lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
+    export LD_LIBRARY_PATH=$(pwd)''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH
+  '';
+
+  env.NIX_CFLAGS_COMPILE = toString ([
+    "-Wno-error"
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Workaround for https://github.com/llvm/llvm-project/issues/48757
+    "-Wno-elaborated-enum-base"
+  ]);
+
+  enableParallelBuilding = true;
+
+  passthru.tests = {
+    inherit (python3.pkgs) grpcio-status grpcio-tools jaxlib;
+    inherit arrow-cpp;
+  };
+
+  meta = with lib; {
+    description = "C based gRPC (C++, Python, Ruby, Objective-C, PHP, C#)";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ lnl7 ];
+    homepage = "https://grpc.io/";
+    platforms = platforms.all;
+    changelog = "https://github.com/grpc/grpc/releases/tag/v${version}";
+  };
+}
diff --git a/pkgs/development/libraries/grpc/default.nix b/pkgs/development/libraries/grpc/default.nix
deleted file mode 100644
index 74fe412380b2..000000000000
--- a/pkgs/development/libraries/grpc/default.nix
+++ /dev/null
@@ -1,123 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, fetchpatch
-, buildPackages
-, cmake
-, zlib
-, c-ares
-, pkg-config
-, re2
-, openssl
-, protobuf
-, grpc
-, abseil-cpp
-, libnsl
-
-# tests
-, python3
-, arrow-cpp
-}:
-
-# This package should be updated together with all related python grpc packages
-# to ensure compatibility.
-# nixpkgs-update: no auto update
-stdenv.mkDerivation rec {
-  pname = "grpc";
-  version = "1.68.1"; # N.B: if you change this, please update:
-    # pythonPackages.grpcio
-    # pythonPackages.grpcio-channelz
-    # pythonPackages.grpcio-health-checking
-    # pythonPackages.grpcio-reflection
-    # pythonPackages.grpcio-status
-    # pythonPackages.grpcio-testing
-    # pythonPackages.grpcio-tools
-
-  src = fetchFromGitHub {
-    owner = "grpc";
-    repo = "grpc";
-    rev = "v${version}";
-    hash = "sha256-Rp+vg90biF6XXa4rVaLPWMjmWYut9XmBPgxQDTnltzk=";
-    fetchSubmodules = true;
-  };
-
-  patches = [
-    (fetchpatch {
-      # armv6l support, https://github.com/grpc/grpc/pull/21341
-      name = "grpc-link-libatomic.patch";
-      url = "https://github.com/lopsided98/grpc/commit/a9b917666234f5665c347123d699055d8c2537b2.patch";
-      hash = "sha256-Lm0GQsz/UjBbXXEE14lT0dcRzVmCKycrlrdBJj+KLu8=";
-    })
-    # fix build of 1.63.0 and newer on darwin: https://github.com/grpc/grpc/issues/36654
-  ] ++ (lib.optional stdenv.hostPlatform.isDarwin ./dynamic-lookup-darwin.patch);
-
-  nativeBuildInputs = [ cmake pkg-config ]
-    ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) grpc;
-  propagatedBuildInputs = [ c-ares re2 zlib abseil-cpp ];
-  buildInputs = [ openssl protobuf ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ libnsl ];
-
-  cmakeFlags = [
-    "-DgRPC_ZLIB_PROVIDER=package"
-    "-DgRPC_CARES_PROVIDER=package"
-    "-DgRPC_RE2_PROVIDER=package"
-    "-DgRPC_SSL_PROVIDER=package"
-    "-DgRPC_PROTOBUF_PROVIDER=package"
-    "-DgRPC_ABSL_PROVIDER=package"
-    "-DBUILD_SHARED_LIBS=ON"
-  ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-    "-D_gRPC_PROTOBUF_PROTOC_EXECUTABLE=${buildPackages.protobuf}/bin/protoc"
-    "-D_gRPC_CPP_PLUGIN=${buildPackages.grpc}/bin/grpc_cpp_plugin"
-  ]
-  # The build scaffold defaults to c++14 on darwin, even when the compiler uses
-  # a more recent c++ version by default [1]. However, downgrades are
-  # problematic, because the compatibility types in abseil will have different
-  # interface definitions than the ones used for building abseil itself.
-  # [1] https://github.com/grpc/grpc/blob/v1.57.0/CMakeLists.txt#L239-L243
-  ++ (let
-    defaultCxxIsOlderThan17 =
-      (stdenv.cc.isClang && lib.versionAtLeast stdenv.cc.cc.version "16.0")
-       || (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.cc.version "11.0");
-    in lib.optionals (stdenv.hostPlatform.isDarwin && defaultCxxIsOlderThan17)
-  [
-    "-DCMAKE_CXX_STANDARD=17"
-  ]);
-
-  # CMake creates a build directory by default, this conflicts with the
-  # basel BUILD file on case-insensitive filesystems.
-  preConfigure = ''
-    rm -vf BUILD
-  '';
-
-  # When natively compiling, grpc_cpp_plugin is executed from the build directory,
-  # needing to load dynamic libraries from the build directory, so we set
-  # LD_LIBRARY_PATH to enable this. When cross compiling we need to avoid this,
-  # since it can cause the grpc_cpp_plugin executable from buildPackages to
-  # crash if build and host architecture are compatible (e. g. pkgsLLVM).
-  preBuild = lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
-    export LD_LIBRARY_PATH=$(pwd)''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH
-  '';
-
-  env.NIX_CFLAGS_COMPILE = toString ([
-    "-Wno-error"
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # Workaround for https://github.com/llvm/llvm-project/issues/48757
-    "-Wno-elaborated-enum-base"
-  ]);
-
-  enableParallelBuilding = true;
-
-  passthru.tests = {
-    inherit (python3.pkgs) grpcio-status grpcio-tools jaxlib;
-    inherit arrow-cpp;
-  };
-
-  meta = with lib; {
-    description = "C based gRPC (C++, Python, Ruby, Objective-C, PHP, C#)";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ lnl7 ];
-    homepage = "https://grpc.io/";
-    platforms = platforms.all;
-    changelog = "https://github.com/grpc/grpc/releases/tag/v${version}";
-  };
-}
diff --git a/pkgs/development/libraries/grpc/dynamic-lookup-darwin.patch b/pkgs/development/libraries/grpc/dynamic-lookup-darwin.patch
deleted file mode 100644
index d72ffcc72190..000000000000
--- a/pkgs/development/libraries/grpc/dynamic-lookup-darwin.patch
+++ /dev/null
@@ -1,11 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 053b9e3784..0979b504da 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -38083,3 +38083,6 @@ generate_pkgconfig(
-   "-lgrpcpp_otel_plugin"
-   "-laddress_sorting -lupb_textformat_lib -lupb_json_lib -lupb_wire_lib -lupb_message_lib -lutf8_range_lib -lupb_mini_descriptor_lib -lupb_mem_lib -lupb_base_lib"
-   "grpcpp_otel_plugin.pc")
-+
-+target_link_options(upb_textformat_lib PRIVATE -Wl,-undefined,dynamic_lookup)
-+target_link_options(upb_json_lib PRIVATE -Wl,-undefined,dynamic_lookup)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 58f4ab07d90a..dcf75172c412 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9210,9 +9210,9 @@ with pkgs;
   goocanvas = callPackage ../development/libraries/goocanvas { };
   goocanvas2 = callPackage ../development/libraries/goocanvas/2.x.nix { };
   goocanvas3 = callPackage ../development/libraries/goocanvas/3.x.nix { };
-  grpc = darwin.apple_sdk_11_0.callPackage ../development/libraries/grpc {
+  grpc = callPackage ../by-name/gr/grpc/package.nix {
     stdenv = if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64
-      then overrideSDK darwin.apple_sdk_11_0.stdenv { darwinMinVersion = "10.13"; }
+      then overrideSDK stdenv { darwinMinVersion = "10.13"; }
       else stdenv;
   };
 
