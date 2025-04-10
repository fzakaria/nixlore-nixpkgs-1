From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] yosys: 0.51 -> 0.54
Date: Thu, 10 Apr 2025 07:59:33 +0000
Message-ID: <397611.patch.5c40143e100d@nixpkgs.nixlore.dev>
In-Reply-To: <397611@nixpkgs.nixlore.dev>
References: <397611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397611/commits/5c40143e100d6b47dc03e6ce003ba256b0784520
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/YosysHQ/yosys/compare/refs/tags/v0.51...refs/tags/v0.54

Changelog: https://github.com/YosysHQ/yosys/releases/tag/v0.54
---
 pkgs/by-name/yo/yosys/fix-clang-build.patch | 14 +++++----
 pkgs/by-name/yo/yosys/package.nix           | 35 +++++++--------------
 2 files changed, 19 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/yo/yosys/fix-clang-build.patch b/pkgs/by-name/yo/yosys/fix-clang-build.patch
index 05ba4fbc5929..63cec283ad65 100644
--- a/pkgs/by-name/yo/yosys/fix-clang-build.patch
+++ b/pkgs/by-name/yo/yosys/fix-clang-build.patch
@@ -1,18 +1,20 @@
+diff --git a/tests/cxxrtl/run-test.sh b/tests/cxxrtl/run-test.sh
+index ee299fc82..595cd3f88 100755
 --- a/tests/cxxrtl/run-test.sh
 +++ b/tests/cxxrtl/run-test.sh
 @@ -5,7 +5,7 @@ set -ex
  run_subtest () {
      local subtest=$1; shift
- 
+
 -    ${CC:-gcc} -std=c++11 -O2 -o cxxrtl-test-${subtest} -I../../backends/cxxrtl/runtime test_${subtest}.cc -lstdc++
 +    ${CXX:-gcc} -std=c++11 -O2 -o cxxrtl-test-${subtest} -I../../backends/cxxrtl/runtime test_${subtest}.cc -lstdc++
      ./cxxrtl-test-${subtest}
  }
- 
+
 @@ -14,4 +14,4 @@ run_subtest value_fuzz
- 
+
  # Compile-only test.
- ../../yosys -p "read_verilog test_unconnected_output.v; proc; clean; write_cxxrtl cxxrtl-test-unconnected_output.cc"
+ ../../yosys -p "read_verilog test_unconnected_output.v; select =*; proc; clean; write_cxxrtl cxxrtl-test-unconnected_output.cc"
 -${CC:-gcc} -std=c++11 -c -o cxxrtl-test-unconnected_output -I../../backends/cxxrtl/runtime cxxrtl-test-unconnected_output.cc
 +${CXX:-gcc} -std=c++11 -c -o cxxrtl-test-unconnected_output -I../../backends/cxxrtl/runtime cxxrtl-test-unconnected_output.cc
 diff --git a/tests/fmt/run-test.sh b/tests/fmt/run-test.sh
@@ -21,7 +23,7 @@ index 998047f83..2a4a59f01 100644
 +++ b/tests/fmt/run-test.sh
 @@ -51,7 +51,7 @@ test_cxxrtl () {
  	local subtest=$1; shift
- 
+
  	../../yosys -p "read_verilog ${subtest}.v; proc; clean; write_cxxrtl -print-output std::cerr yosys-${subtest}.cc"
 -	${CC:-gcc} -std=c++11 -o yosys-${subtest} -I../../backends/cxxrtl/runtime ${subtest}_tb.cc -lstdc++
 +	${CXX:-gcc} -std=c++11 -o yosys-${subtest} -I../../backends/cxxrtl/runtime ${subtest}_tb.cc -lstdc++
@@ -29,7 +31,7 @@ index 998047f83..2a4a59f01 100644
  	iverilog -o iverilog-${subtest} ${subtest}.v ${subtest}_tb.v
  	./iverilog-${subtest} |grep -v '\$finish called' >iverilog-${subtest}.log
 @@ -69,7 +69,7 @@ diff iverilog-always_full.log iverilog-always_full-1.log
- 
+
  ../../yosys -p "read_verilog display_lm.v" >yosys-display_lm.log
  ../../yosys -p "read_verilog display_lm.v; write_cxxrtl yosys-display_lm.cc"
 -${CC:-gcc} -std=c++11 -o yosys-display_lm_cc -I../../backends/cxxrtl/runtime display_lm_tb.cc -lstdc++
diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
index 9561e2a40523..f42939b2d906 100644
--- a/pkgs/by-name/yo/yosys/package.nix
+++ b/pkgs/by-name/yo/yosys/package.nix
@@ -14,7 +14,6 @@
   readline,
   tcl,
   zlib,
-  boost,
 
   # tests
   gtkwave,
@@ -86,13 +85,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "yosys";
-  version = "0.51";
+  version = "0.54";
 
   src = fetchFromGitHub {
     owner = "YosysHQ";
     repo = "yosys";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y2Gf3CXd1em+4dlIo2+dwfZbqahM3kqG0rZUTjkIZak=";
+    hash = "sha256-yEAZvdBc+923a0OTtaCpTbrl33kcmvgwFlL5VEssHkQ=";
     fetchSubmodules = true;
     leaveDotGit = true;
     postFetch = ''
@@ -110,20 +109,11 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   enableParallelBuilding = true;
-  nativeBuildInputs =
-    [
-      bison
-      flex
-      pkg-config
-    ]
-    ++ lib.optionals enablePython [
-      (python3.withPackages (
-        p: with p; [
-          pip
-          setuptools
-        ]
-      ))
-    ];
+  nativeBuildInputs = [
+    bison
+    flex
+    pkg-config
+  ];
 
   propagatedBuildInputs =
     [
@@ -131,24 +121,21 @@ stdenv.mkDerivation (finalAttrs: {
       readline
       tcl
       zlib
-    ]
-    ++ lib.optionals enablePython [
       (python3.withPackages (
         pp: with pp; [
           click
         ]
       ))
-      (boost.override {
-        enablePython = true;
-        python = python3;
-      })
+    ]
+    ++ lib.optionals enablePython [
+      python3.pkgs.boost
     ];
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
   patches = [
     ./plugin-search-dirs.patch
-    ./fix-clang-build.patch # see https://github.com/YosysHQ/yosys/issues/2011
+    ./fix-clang-build.patch
   ];
 
   postPatch = ''
