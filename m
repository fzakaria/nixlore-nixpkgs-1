From: "Mikhail Klementev" <root@dumpstack.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] symcc: init at 1.0-unstable-2024-07-16
Date: Sun, 27 Oct 2024 12:59:21 +0000
Message-ID: <351654.patch.92dd7dbb617b@nixpkgs.nixlore.dev>
In-Reply-To: <351654@nixpkgs.nixlore.dev>
References: <351654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351654/commits/92dd7dbb617bb5a75628725e1f9917122a239914
X-GitHub-Login: jollheef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/symcc/package.nix | 69 +++++++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/sy/symcc/package.nix

diff --git a/pkgs/by-name/sy/symcc/package.nix b/pkgs/by-name/sy/symcc/package.nix
new file mode 100644
index 000000000000..fca634adcad8
--- /dev/null
+++ b/pkgs/by-name/sy/symcc/package.nix
@@ -0,0 +1,69 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  llvm_17,
+  clang_17,
+  z3,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation {
+  pname = "symcc";
+  version = "1.0-unstable-2024-07-16";
+
+  src = fetchFromGitHub {
+    owner = "eurecom-s3";
+    repo = "symcc";
+    rev = "65a3633992318ded8939629eda54022932fd582d";
+    hash = "sha256-WzZLeq+if7FyQKkSMDiqxnjtbb7eg8EVuNkCwxyEryM=";
+    fetchSubmodules = true;
+  };
+
+  cmakeFlags = [
+    "-DZ3_TRUST_SYSTEM_VERSION=on"
+    "-DSYMCC_RT_BACKEND=qsym"
+  ];
+
+  postPatch = ''
+    echo 'install(TARGETS SymCC LIBRARY DESTINATION '\$'{CMAKE_INSTALL_LIBDIR})' >> CMakeLists.txt
+  '';
+
+  postInstall = ''
+    cp SymCCRuntime-prefix/src/SymCCRuntime-build/libsymcc-rt.{a,so} $out/lib/
+
+    install -Dm755 symcc sym++ -t $out/bin
+
+    wrapProgram $out/bin/symcc \
+      --set SYMCC_RUNTIME_DIR $out/lib \
+      --set SYMCC_PASS_DIR $out/lib
+
+    wrapProgram $out/bin/sym++ \
+      --set SYMCC_RUNTIME_DIR $out/lib \
+      --set SYMCC_PASS_DIR $out/lib
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    llvm_17
+    clang_17
+    makeWrapper
+  ];
+
+  buildInputs = [
+    llvm_17
+    z3
+  ];
+
+  meta = {
+    description = "Efficient compiler-based symbolic execution";
+    homepage = "https://www.s3.eurecom.fr/tools/symbolic_execution/symcc.html";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.dump_stack ];
+    platforms = lib.platforms.linux;
+    mainProgram = "symcc";
+  };
+}
