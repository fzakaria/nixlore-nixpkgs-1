From: "Taeer Bar-Yam" <taeer.bar-yam@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] attempt to fix redpanda-server (WIP)
Date: Wed, 06 Dec 2023 17:45:55 +0000
Message-ID: <272521.patch.a8f6fd870503@nixpkgs.nixlore.dev>
In-Reply-To: <272521@nixpkgs.nixlore.dev>
References: <272521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272521/commits/a8f6fd870503839efaf2c2141478edab01159d39
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/redpanda/default.nix            |  2 +-
 pkgs/servers/redpanda/missing_includes.patch | 33 +++++++++++++++
 pkgs/servers/redpanda/seastar.nix            | 30 ++++++++++----
 pkgs/servers/redpanda/server.nix             | 43 ++++++++++++++++----
 pkgs/servers/redpanda/typename.patch         | 22 ++++++++++
 5 files changed, 114 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/servers/redpanda/missing_includes.patch
 create mode 100644 pkgs/servers/redpanda/typename.patch

diff --git a/pkgs/servers/redpanda/default.nix b/pkgs/servers/redpanda/default.nix
index 3387ef3c6f11..6ed6401d8e94 100644
--- a/pkgs/servers/redpanda/default.nix
+++ b/pkgs/servers/redpanda/default.nix
@@ -7,7 +7,7 @@
 , stdenv
 }:
 let
-  version = "23.2.14";
+  version = "23.2.17";
   src = fetchFromGitHub {
     owner = "redpanda-data";
     repo = "redpanda";
diff --git a/pkgs/servers/redpanda/missing_includes.patch b/pkgs/servers/redpanda/missing_includes.patch
new file mode 100644
index 000000000000..296efcd53941
--- /dev/null
+++ b/pkgs/servers/redpanda/missing_includes.patch
@@ -0,0 +1,33 @@
+diff --git a/src/v/security/gssapi_principal_mapper.cc b/src/v/security/gssapi_principal_mapper.cc
+index 3a8a553cef..2403a0f97c 100644
+--- a/src/v/security/gssapi_principal_mapper.cc
++++ b/src/v/security/gssapi_principal_mapper.cc
+@@ -17,6 +17,7 @@
+ #include <boost/algorithm/string/case_conv.hpp>
+ #include <fmt/format.h>
+ #include <fmt/ostream.h>
++#include <re2/re2.h>
+ 
+ #include <charconv>
+ 
+@@ -91,7 +92,7 @@ parse_rules(const std::vector<ss::sstring>& unparsed_rules) {
+             if (conv_rc.ec != std::errc()) {
+                 throw std::runtime_error(
+                   "Invalid rule - Invalid value for number of components: "
+-                  + num_components_str.as_string());
++                  + std::string(num_components_str));
+             }
+             gssapi_rule::case_change_operation case_change
+               = gssapi_rule::case_change_operation::noop;
+diff --git a/src/v/utils/log_hist.h b/src/v/utils/log_hist.h
+index 6fb3272de5..abc436f439 100644
+--- a/src/v/utils/log_hist.h
++++ b/src/v/utils/log_hist.h
+@@ -18,6 +18,7 @@
+ #include <bit>
+ #include <chrono>
+ #include <cstdint>
++#include <optional>
+ 
+ /*
+  * A histogram implementation
diff --git a/pkgs/servers/redpanda/seastar.nix b/pkgs/servers/redpanda/seastar.nix
index 3c7120e6c876..30bf39d78ce2 100644
--- a/pkgs/servers/redpanda/seastar.nix
+++ b/pkgs/servers/redpanda/seastar.nix
@@ -12,7 +12,7 @@
 , liburing
 , libxfs
 , lksctp-tools
-, llvmPackages_14
+, llvmPackages_15
 , lz4
 , ninja
 , numactl
@@ -25,16 +25,18 @@
 }:
 let
   pname = "seastar";
-  version = "22.11.0";
+  # see redpanda/cmake/dependencies.cmake
+  version = "1e2ad26ac57c1130190f3f41237af0907aab17d8";
 in
-llvmPackages_14.stdenv.mkDerivation {
+llvmPackages_15.stdenv.mkDerivation {
   inherit pname version;
   strictDeps = true;
   src = fetchFromGitHub {
     owner = "redpanda-data";
     repo = "seastar";
-    rev = "30d3a28bde08d2228b4e560c173b89fdd94c3f05";
-    sha256 = "sha256-Xzu7AJMkvE++BGEqluod3fwMEIpDnbCczmlEad0/4v4=";
+    # 23.3.x is a branch; in nix we have to pin to a particular commit
+    rev = version; # "7ca1eaebf1fffed2858cec92b74aea1415c73913";
+    sha256 = "sha256-nGDw9FwasVfHc1RuBH29SR17x5uNS0CbBsDwOdUvH0s=";
   };
   nativeBuildInputs = [
     cmake
@@ -63,15 +65,27 @@ llvmPackages_14.stdenv.mkDerivation {
     valgrind
     yaml-cpp
   ];
-  patches = [
-    ./seastar-fixes.patch
-  ];
+  # patches = [
+  #   ./seastar-fixes.patch
+  # ];
   postPatch = ''
     patchShebangs ./scripts/seastar-json2code.py
   '';
   cmakeFlags = [
     "-DSeastar_EXCLUDE_DEMOS_FROM_ALL=ON"
     "-DSeastar_EXCLUDE_TESTS_FROM_ALL=ON"
+
+    # from redpanda/cmake/oss.cmake.in
+    # NOTE: redpanda expects to be building seastar itself, whereas we build it in a separate package.
+    "-DSeastar_CXX_FLAGS=-Wno-error"
+    "-DSeastar_DPDK=OFF"
+    "-DSeastar_APPS=OFF"
+    "-DSeastar_DEMOS=OFF"
+    "-DSeastar_DOCS=OFF"
+    "-DSeastar_TESTING=OFF"
+    "-DSeastar_API_LEVEL=6"
+    "-DSeastar_CXX_DIALECT=c++20"
+    # "-DSeastar_UNUSED_RESULT_ERROR=ON"
   ];
   doCheck = false;
   meta = with lib; {
diff --git a/pkgs/servers/redpanda/server.nix b/pkgs/servers/redpanda/server.nix
index ec4250820d3a..696e7e0b7fa0 100644
--- a/pkgs/servers/redpanda/server.nix
+++ b/pkgs/servers/redpanda/server.nix
@@ -1,5 +1,7 @@
-{ abseil-cpp_202206
+{ stdenv
+, abseil-cpp_202206
 , avro-cpp
+, boost
 , callPackage
 , ccache
 , cmake
@@ -10,14 +12,16 @@
 , dpdk
 , git
 , lib
-, llvmPackages_14
-, llvm_14
+, libpthreadstubs
+, llvmPackages_15
+, libxml2
 , ninja
 , p11-kit
 , pkg-config
 , procps
 , protobuf_21
 , python3
+, re2
 , snappy
 , src
 , unzip
@@ -38,8 +42,12 @@ let
     ps.jsonschema
   ]);
   rapidjson = callPackage ./rapidjson.nix { };
+  boost' = boost.override {
+    enablePython = true;
+    python = python3.withPackages pythonPackages;
+  };
 in
-llvmPackages_14.stdenv.mkDerivation rec {
+llvmPackages_15.stdenv.mkDerivation rec {
   inherit pname version src;
 
   preConfigure = ''
@@ -49,6 +57,8 @@ llvmPackages_14.stdenv.mkDerivation rec {
   '';
   patches = [
     ./redpanda.patch
+    ./typename.patch
+    ./missing_includes.patch
   ];
   postPatch = ''
     # Fix 'error: use of undeclared identifier 'roaring'; did you mean 'Roaring
@@ -73,7 +83,7 @@ llvmPackages_14.stdenv.mkDerivation rec {
     cmake
     curl
     git
-    llvm_14
+    llvmPackages_15.llvm
     ninja
     pkg-config
     procps
@@ -88,20 +98,39 @@ llvmPackages_14.stdenv.mkDerivation rec {
     "-Wno-dev"
     "-DGIT_VER=${version}"
     "-DGIT_CLEAN_DIRTY=\"\""
+
+    # fixing 'no member named nullopt in namespace std'
+    # "-DCMAKE_CXX_FLAGS=-std=c++20"
+    # "-DBASE_CXX_FLAG_LIST=-stdlib=libc++"
+    # "-DCMAKE_EXE_LINKER_FLAGS='-lpthread -lc++ -lc++abi' "
   ];
+  # preConfigure = ''
+    # not sure how to give this argument multiple flags in `cmakeFlags`
+    # cmakeFlagsArray+=(-DCMAKE_EXE_LINKER_FLAGS="-Wl,-lpthread -Wl,-lc++ -Wl,-lc++abi")
+  # '';
+
+
+  # SEE: https://github.com/NixOS/nixpkgs/issues/12857
+  # NIX_LDFLAGS="-lpthread -L${libpthreadstubs}/lib";
 
   buildInputs = [
+    # boost
+    # libpthreadstubs
     abseil-cpp_202206
     avro-cpp
     base64
+    # boost'
+    # boost.dev
     crc32c
     croaring
     ctre
     dpdk
     hdr-histogram
+    libxml2
     p11-kit
     protobuf_21
     rapidjson
+    re2
     seastar
     snappy
     xxHash
@@ -109,9 +138,9 @@ llvmPackages_14.stdenv.mkDerivation rec {
   ];
 
   meta = with lib; {
-    broken = true;
+    # broken = true;
     description = "Kafka-compatible streaming platform.";
-    license = licenses.bsl11;
+    license = licenses.gpl3;
     longDescription = ''
       Redpanda is a Kafka-compatible streaming data platform that is
       proven to be 10x faster and 6x lower in total costs. It is also JVM-free,
diff --git a/pkgs/servers/redpanda/typename.patch b/pkgs/servers/redpanda/typename.patch
new file mode 100644
index 000000000000..a1fd4166ba6e
--- /dev/null
+++ b/pkgs/servers/redpanda/typename.patch
@@ -0,0 +1,22 @@
+diff --git a/src/v/utils/stable_iterator_adaptor.h b/src/v/utils/stable_iterator_adaptor.h
+index 424bcb82fd..d28bc5b66e 100644
+--- a/src/v/utils/stable_iterator_adaptor.h
++++ b/src/v/utils/stable_iterator_adaptor.h
+@@ -73,7 +73,7 @@ private:
+         }
+     }
+ 
+-    void advance(base::difference_type diff) {
++    void advance(typename base::difference_type diff) {
+         validate_revision();
+         std::advance(this->base_reference(), diff);
+     }
+@@ -83,7 +83,7 @@ private:
+         this->base_reference()++;
+     }
+ 
+-    base::reference dereference() const {
++    typename base::reference dereference() const {
+         validate_revision();
+         return *(this->base_reference());
+     }
