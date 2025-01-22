From: "Matthew Toohey" <contact@mtoohey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gem5, m5ops: init at 24.1.0.3
Date: Wed, 22 Jan 2025 04:35:59 +0000
Message-ID: <375739.patch.120221b7da9a@nixpkgs.nixlore.dev>
In-Reply-To: <375739@nixpkgs.nixlore.dev>
References: <375739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375739/commits/120221b7da9a6f56c0ea3187faa82a3bc41d1787
X-GitHub-Login: mtoohey31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gem5/include-algorithm.patch | 12 ++++
 pkgs/by-name/ge/gem5/package.nix             | 70 ++++++++++++++++++++
 pkgs/by-name/m5/m5ops/package.nix            | 52 +++++++++++++++
 3 files changed, 134 insertions(+)
 create mode 100644 pkgs/by-name/ge/gem5/include-algorithm.patch
 create mode 100644 pkgs/by-name/ge/gem5/package.nix
 create mode 100644 pkgs/by-name/m5/m5ops/package.nix

diff --git a/pkgs/by-name/ge/gem5/include-algorithm.patch b/pkgs/by-name/ge/gem5/include-algorithm.patch
new file mode 100644
index 000000000000..afeb14b8857c
--- /dev/null
+++ b/pkgs/by-name/ge/gem5/include-algorithm.patch
@@ -0,0 +1,12 @@
+diff --git a/src/base/random.hh b/src/base/random.hh
+index 0b287f95052..b3550a0f3df 100644
+--- a/src/base/random.hh
++++ b/src/base/random.hh
+@@ -45,6 +45,7 @@
+ #ifndef __BASE_RANDOM_HH__
+ #define __BASE_RANDOM_HH__
+ 
++#include <algorithm>
+ #include <random>
+ #include <string>
+ #include <type_traits>
diff --git a/pkgs/by-name/ge/gem5/package.nix b/pkgs/by-name/ge/gem5/package.nix
new file mode 100644
index 000000000000..47f36734276b
--- /dev/null
+++ b/pkgs/by-name/ge/gem5/package.nix
@@ -0,0 +1,70 @@
+{
+  boost,
+  capstone,
+  fetchFromGitHub,
+  gperftools,
+  hdf5-cpp,
+  isa ? "X86", # ARM, NULL, MIPS, POWER, RISCV, SPARC, or X86
+  lib,
+  libpng,
+  m4,
+  protobuf_21,
+  python3,
+  scons,
+  stdenv,
+  variant ? "opt", # debug, opt, or fast
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gem5-${isa}-${variant}";
+  version = "24.1.0.3";
+
+  src = fetchFromGitHub {
+    owner = "gem5";
+    repo = "gem5";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MLceCx4Sv+LHDXdmc4wuIArDZjelh7dDqmnPGNVJ2zo=";
+  };
+
+  nativeBuildInputs = [
+    m4
+    python3
+    scons
+  ];
+
+  buildInputs = [
+    boost
+    capstone
+    gperftools # provides tcmalloc
+    hdf5-cpp
+    libpng
+    protobuf_21
+    zlib
+  ];
+
+  buildFlags = [ "build/${isa}/gem5.${variant}" ];
+
+  enableParallelBuilding = true;
+
+  preBuild = ''
+    patchShebangs .
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp build/${isa}/gem5.${variant} $out/bin/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A modular platform for computer-system architecture research";
+    homepage = "https://www.gem5.org/";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.linux;
+    mainProgram = "gem5.${variant}";
+  };
+})
diff --git a/pkgs/by-name/m5/m5ops/package.nix b/pkgs/by-name/m5/m5ops/package.nix
new file mode 100644
index 000000000000..69aa89781fdf
--- /dev/null
+++ b/pkgs/by-name/m5/m5ops/package.nix
@@ -0,0 +1,52 @@
+{
+  fetchFromGitHub,
+  glibc,
+  isa ? "x86", # x86, arm, thumb, sparc, arm64, or riscv
+  lib,
+  scons,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "m5ops-${isa}";
+  version = "24.1.0.3";
+
+  src = fetchFromGitHub {
+    owner = "gem5";
+    repo = "gem5";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MLceCx4Sv+LHDXdmc4wuIArDZjelh7dDqmnPGNVJ2zo=";
+  };
+
+  nativeBuildInputs = [ scons ];
+
+  buildInputs = [ glibc.static ];
+
+  sourceRoot = "source/util/m5";
+
+  buildFlags = [ "build/${isa}/out/m5" ];
+
+  # Needed so the build script doesn't hide all Nix environment variables.
+  postPatch = ''
+    substituteInPlace SConstruct \
+      --replace-fail "Environment()" "Environment(ENV=os.environ)"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,lib}
+    cp build/${isa}/out/m5 $out/bin/
+    cp build/${isa}/out/libm5.a $out/lib/
+    cp -r ../../include $out/include
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Special instructions for gem5";
+    homepage = "https://www.gem5.org/";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.linux;
+  };
+})
