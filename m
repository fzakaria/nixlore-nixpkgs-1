From: "Alexis Praga" <alexis.praga@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] init: dragmap 1.3.0
Date: Mon, 29 Apr 2024 10:17:01 +0000
Message-ID: <307720.patch.c5998616d5b5@nixpkgs.nixlore.dev>
In-Reply-To: <307720@nixpkgs.nixlore.dev>
References: <307720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307720/commits/c5998616d5b55fd099c099210b431e26378b439f
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Genomic mapper. Open-source version of DRAGEN.
Tests are run during execution with google-tests.
---
 pkgs/by-name/dr/dragmap/cstdint.patch | 60 +++++++++++++++++++++++++++
 pkgs/by-name/dr/dragmap/package.nix   | 59 ++++++++++++++++++++++++++
 2 files changed, 119 insertions(+)
 create mode 100644 pkgs/by-name/dr/dragmap/cstdint.patch
 create mode 100644 pkgs/by-name/dr/dragmap/package.nix

diff --git a/pkgs/by-name/dr/dragmap/cstdint.patch b/pkgs/by-name/dr/dragmap/cstdint.patch
new file mode 100644
index 000000000000..b9b0721173d7
--- /dev/null
+++ b/pkgs/by-name/dr/dragmap/cstdint.patch
@@ -0,0 +1,60 @@
+diff --git a/src/include/map/SeedPosition.hpp b/src/include/map/SeedPosition.hpp
+index 30a7d47..c05af16 100644
+--- a/src/include/map/SeedPosition.hpp
++++ b/src/include/map/SeedPosition.hpp
+@@ -16,6 +16,7 @@
+ #define MAP_SEED_POSITION_HPP
+ 
+ #include <ostream>
++#include <cstdint>
+ 
+ #include "sequences/Seed.hpp"
+ 
+diff --git a/src/include/sequences/Read.hpp b/src/include/sequences/Read.hpp
+index 460c1cb..c7ff619 100644
+--- a/src/include/sequences/Read.hpp
++++ b/src/include/sequences/Read.hpp
+@@ -16,6 +16,7 @@
+ #define SEQUENCES_READ_HPP
+ 
+ #include <iostream>
++#include <cstdint>
+ #include <string>
+ #include <vector>
+ 
+diff --git a/src/include/sequences/Seed.hpp b/src/include/sequences/Seed.hpp
+index a242153..dd4d23b 100644
+--- a/src/include/sequences/Seed.hpp
++++ b/src/include/sequences/Seed.hpp
+@@ -16,6 +16,7 @@
+ #define SEQUENCES_SEED_HPP
+ 
+ #include <ostream>
++#include <cstdint>
+ #include <vector>
+ 
+ #include "sequences/Read.hpp"
+diff --git a/src/lib/sequences/tests/unit/CrcHasherMocks.hpp b/src/lib/sequences/tests/unit/CrcHasherMocks.hpp
+index 1866be7..5d9b7d7 100644
+--- a/src/lib/sequences/tests/unit/CrcHasherMocks.hpp
++++ b/src/lib/sequences/tests/unit/CrcHasherMocks.hpp
+@@ -2,6 +2,7 @@
+ 
+ #include <array>
+ #include <cassert>
++#include <cstdint>
+ #include <cstdlib>
+ #include <string>
+ 
+diff --git a/stubs/dragen/src/host/dragen_api/read_group_list.hpp b/stubs/dragen/src/host/dragen_api/read_group_list.hpp
+index eefb9ae..623a77f 100644
+--- a/stubs/dragen/src/host/dragen_api/read_group_list.hpp
++++ b/stubs/dragen/src/host/dragen_api/read_group_list.hpp
+@@ -14,6 +14,7 @@
+ #define __READ_GROUP_LIST_HPP__
+ 
+ #include "dragen_exception.hpp"
++#include <cstdint>
+ class ReadGroupList {
+ public:
+   const std::string &getReadGroupName(const uint16_t idx) const {
diff --git a/pkgs/by-name/dr/dragmap/package.nix b/pkgs/by-name/dr/dragmap/package.nix
new file mode 100644
index 000000000000..5108c7e63a05
--- /dev/null
+++ b/pkgs/by-name/dr/dragmap/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  boost,
+  cmake,
+  gtest,
+  zlib,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "DRAGMAP";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "Illumina";
+    repo = pname;
+    rev = "${version}";
+    fetchSubmodules = true;
+    sha256 = "sha256-f1jsOErriS1I/iUS4CzJ3+Dz8SMUve/ccb3KaE+L7U8=";
+  };
+
+  nativebuildInputs = [ boost ];
+  buildInputs = [
+    gtest
+    zlib
+  ];
+
+  patches = [ ./cstdint.patch ];
+
+  GTEST_INCLUDEDIR = "${gtest.dev}/include";
+  CPPFLAGS = "-I ${boost.dev}/include";
+  LDFLAGS = "-L ${boost.out}/lib";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp build/release/dragen-os $out/bin/
+
+    runHook postInstall
+  '';
+
+  # Tests are launched by default from makefile
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Open Source version of Dragen mapper for genomics";
+    mainProgram = "dragen-os";
+    longDescription = ''
+      DRAGMAP is an open-source software implementation of the DRAGEN mapper,
+      which the Illumina team created to procude the same results as their
+      proprietary DRAGEN hardware.
+    '';
+    license = licenses.gpl3;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ apraga ];
+  };
+}
