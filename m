From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sparse: move to by-name and modernize
Date: Fri, 31 Jan 2025 23:28:34 +0000
Message-ID: <378371.patch.547a3ea57330@nixpkgs.nixlore.dev>
In-Reply-To: <378371@nixpkgs.nixlore.dev>
References: <378371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378371/commits/547a3ea573307c92df34301e6dce4640b11edbe2
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/sp/sparse/package.nix            | 68 +++++++++++++++++++
 pkgs/by-name/sp/sparse/tests.nix              | 36 ++++++++++
 .../tools/analysis/sparse/default.nix         | 68 -------------------
 .../tools/analysis/sparse/tests.nix           | 36 ----------
 pkgs/top-level/all-packages.nix               |  4 --
 5 files changed, 104 insertions(+), 108 deletions(-)
 create mode 100644 pkgs/by-name/sp/sparse/package.nix
 create mode 100644 pkgs/by-name/sp/sparse/tests.nix
 delete mode 100644 pkgs/development/tools/analysis/sparse/default.nix
 delete mode 100644 pkgs/development/tools/analysis/sparse/tests.nix

diff --git a/pkgs/by-name/sp/sparse/package.nix b/pkgs/by-name/sp/sparse/package.nix
new file mode 100644
index 000000000000..74bbcf29e369
--- /dev/null
+++ b/pkgs/by-name/sp/sparse/package.nix
@@ -0,0 +1,68 @@
+{
+  callPackage,
+  fetchurl,
+  lib,
+  stdenv,
+  gtk3,
+  pkg-config,
+  libxml2,
+  llvm_14,
+  perl,
+  sqlite,
+}:
+
+let
+  GCC_BASE = "${stdenv.cc.cc}/lib/gcc/${stdenv.hostPlatform.uname.processor}-unknown-linux-gnu/${stdenv.cc.cc.version}";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sparse";
+  version = "0.6.4";
+
+  src = fetchurl {
+    url = "mirror://kernel/software/devel/sparse/dist/sparse-${finalAttrs.version}.tar.xz";
+    hash = "sha256-arKLSZG8au29c1UCkTYKpqs99B9ZIGqb3paQIIpuOHw=";
+  };
+
+  preConfigure = ''
+    sed -i 's|"/usr/include"|"${stdenv.cc.libc.dev}/include"|' pre-process.c
+    sed -i 's|qx(\$ccom -print-file-name=)|"${GCC_BASE}"|' cgcc
+  '';
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    gtk3
+    libxml2
+    llvm_14
+    perl
+    sqlite
+  ];
+  doCheck = true;
+  buildFlags = [ "GCC_BASE:=${GCC_BASE}" ];
+
+  # Test failures with "fortify3" on, such as:
+  # +*** buffer overflow detected ***: terminated
+  # +Aborted (core dumped)
+  # error: Actual exit value does not match the expected one.
+  # error: expected 0, got 134.
+  # error: FAIL: test 'bool-float.c' failed
+  hardeningDisable = [ "fortify3" ];
+
+  passthru.tests = {
+    simple-execution = callPackage ./tests.nix { };
+  };
+
+  meta = {
+    description = "Semantic parser for C";
+    homepage = "https://git.kernel.org/pub/scm/devel/sparse/sparse.git/";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      thoughtpolice
+      jkarlson
+    ];
+  };
+})
diff --git a/pkgs/by-name/sp/sparse/tests.nix b/pkgs/by-name/sp/sparse/tests.nix
new file mode 100644
index 000000000000..2c87ed7f4ac7
--- /dev/null
+++ b/pkgs/by-name/sp/sparse/tests.nix
@@ -0,0 +1,36 @@
+{
+  runCommand,
+  gcc,
+  sparse,
+  writeText,
+}:
+let
+  src = writeText "CODE.c" ''
+    #include <stdio.h>
+    #include <stddef.h>
+    #include <stdlib.h>
+
+    int main(int argc, char *argv[]) {
+      return EXIT_SUCCESS;
+    }
+  '';
+in
+runCommand "${sparse.pname}-tests"
+  {
+    buildInputs = [
+      gcc
+      sparse
+    ];
+    meta.timeout = 3;
+  }
+  ''
+    set -eu
+    ${sparse}/bin/cgcc ${src} > output 2>&1 || ret=$?
+    if [[ -z $(<output) ]]; then
+      mv output $out
+    else
+      echo "Test build returned $ret"
+      cat output
+      exit 1
+    fi
+  ''
diff --git a/pkgs/development/tools/analysis/sparse/default.nix b/pkgs/development/tools/analysis/sparse/default.nix
deleted file mode 100644
index 1d0f338228e9..000000000000
--- a/pkgs/development/tools/analysis/sparse/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  callPackage,
-  fetchurl,
-  lib,
-  stdenv,
-  gtk3,
-  pkg-config,
-  libxml2,
-  llvm,
-  perl,
-  sqlite,
-}:
-
-let
-  GCC_BASE = "${stdenv.cc.cc}/lib/gcc/${stdenv.hostPlatform.uname.processor}-unknown-linux-gnu/${stdenv.cc.cc.version}";
-in
-stdenv.mkDerivation rec {
-  pname = "sparse";
-  version = "0.6.4";
-
-  src = fetchurl {
-    url = "mirror://kernel/software/devel/sparse/dist/${pname}-${version}.tar.xz";
-    sha256 = "sha256-arKLSZG8au29c1UCkTYKpqs99B9ZIGqb3paQIIpuOHw=";
-  };
-
-  preConfigure = ''
-    sed -i 's|"/usr/include"|"${stdenv.cc.libc.dev}/include"|' pre-process.c
-    sed -i 's|qx(\$ccom -print-file-name=)|"${GCC_BASE}"|' cgcc
-  '';
-
-  makeFlags = [
-    "PREFIX=${placeholder "out"}"
-  ];
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    gtk3
-    libxml2
-    llvm
-    perl
-    sqlite
-  ];
-  doCheck = true;
-  buildFlags = [ "GCC_BASE:=${GCC_BASE}" ];
-
-  # Test failures with "fortify3" on, such as:
-  # +*** buffer overflow detected ***: terminated
-  # +Aborted (core dumped)
-  # error: Actual exit value does not match the expected one.
-  # error: expected 0, got 134.
-  # error: FAIL: test 'bool-float.c' failed
-  hardeningDisable = [ "fortify3" ];
-
-  passthru.tests = {
-    simple-execution = callPackage ./tests.nix { };
-  };
-
-  meta = with lib; {
-    description = "Semantic parser for C";
-    homepage = "https://git.kernel.org/pub/scm/devel/sparse/sparse.git/";
-    license = licenses.mit;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [
-      thoughtpolice
-      jkarlson
-    ];
-  };
-}
diff --git a/pkgs/development/tools/analysis/sparse/tests.nix b/pkgs/development/tools/analysis/sparse/tests.nix
deleted file mode 100644
index 2c87ed7f4ac7..000000000000
--- a/pkgs/development/tools/analysis/sparse/tests.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  runCommand,
-  gcc,
-  sparse,
-  writeText,
-}:
-let
-  src = writeText "CODE.c" ''
-    #include <stdio.h>
-    #include <stddef.h>
-    #include <stdlib.h>
-
-    int main(int argc, char *argv[]) {
-      return EXIT_SUCCESS;
-    }
-  '';
-in
-runCommand "${sparse.pname}-tests"
-  {
-    buildInputs = [
-      gcc
-      sparse
-    ];
-    meta.timeout = 3;
-  }
-  ''
-    set -eu
-    ${sparse}/bin/cgcc ${src} > output 2>&1 || ret=$?
-    if [[ -z $(<output) ]]; then
-      mv output $out
-    else
-      echo "Test build returned $ret"
-      cat output
-      exit 1
-    fi
-  ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c16d3533f94e..2fba2e6797b6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8281,10 +8281,6 @@ with pkgs;
 
   snowman = qt5.callPackage ../development/tools/analysis/snowman { };
 
-  sparse = callPackage ../development/tools/analysis/sparse {
-    llvm = llvm_14;
-  };
-
   speedtest-cli = with python3Packages; toPythonApplication speedtest-cli;
 
   splint = callPackage ../development/tools/analysis/splint {
