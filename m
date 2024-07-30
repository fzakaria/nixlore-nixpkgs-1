From: "Robert Glossop" <robgssp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c2ffi: add wrapper script and setup hook
Date: Tue, 30 Jul 2024 20:07:54 +0000
Message-ID: <331152.patch.900e85409e41@nixpkgs.nixlore.dev>
In-Reply-To: <331152@nixpkgs.nixlore.dev>
References: <331152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331152/commits/900e85409e410cd34a9df8ef87386a928ce3213b
X-GitHub-Login: robgssp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

c2ffi needs to know include paths similar to cc's, so add a wrapper
and hook similar to cc-wrapper to collect them.
---
 pkgs/development/tools/misc/c2ffi/c2ffi-wrapper.sh |  3 +++
 pkgs/development/tools/misc/c2ffi/default.nix      | 13 +++++++++++++
 pkgs/development/tools/misc/c2ffi/setup-hook.sh    | 13 +++++++++++++
 pkgs/top-level/all-packages.nix                    |  3 +++
 4 files changed, 32 insertions(+)
 create mode 100755 pkgs/development/tools/misc/c2ffi/c2ffi-wrapper.sh
 create mode 100644 pkgs/development/tools/misc/c2ffi/setup-hook.sh

diff --git a/pkgs/development/tools/misc/c2ffi/c2ffi-wrapper.sh b/pkgs/development/tools/misc/c2ffi/c2ffi-wrapper.sh
new file mode 100755
index 000000000000..6033a4020320
--- /dev/null
+++ b/pkgs/development/tools/misc/c2ffi/c2ffi-wrapper.sh
@@ -0,0 +1,3 @@
+#!/bin/sh
+
+exec @c2ffi@ $@ -I . -i @libc@/include -i @clang@/resource-root/include $NIX_C2FFI_FLAGS
diff --git a/pkgs/development/tools/misc/c2ffi/default.nix b/pkgs/development/tools/misc/c2ffi/default.nix
index d83381080a5f..03f2adaf9388 100644
--- a/pkgs/development/tools/misc/c2ffi/default.nix
+++ b/pkgs/development/tools/misc/c2ffi/default.nix
@@ -3,6 +3,7 @@
 , cmake
 , llvmPackages_16
 , unstableGitUpdater
+, c2ffiHook
 }:
 
 let
@@ -33,12 +34,24 @@ llvmPackages.stdenv.mkDerivation {
     cmake
   ];
 
+  propagatedBuildInputs = [ c2ffiHook ];
+
   buildInputs = [
     llvmPackages.llvm
     llvmPackages.clang
     llvmPackages.libclang
   ];
 
+  postInstall = ''
+    mv $out/bin/c2ffi $out/bin/.c2ffi-wrapped
+    export c2ffi=$out/bin/.c2ffi-wrapped
+    export libc=${llvmPackages.stdenv.cc.libc.dev}
+    export clang=${llvmPackages.stdenv.cc}
+
+    substituteAll ${./c2ffi-wrapper.sh} $out/bin/c2ffi
+    chmod a+x $out/bin/c2ffi
+  '';
+
   # This isn't much, but...
   doInstallCheck = true;
   installCheckPhase = ''
diff --git a/pkgs/development/tools/misc/c2ffi/setup-hook.sh b/pkgs/development/tools/misc/c2ffi/setup-hook.sh
new file mode 100644
index 000000000000..c70a1f77e47b
--- /dev/null
+++ b/pkgs/development/tools/misc/c2ffi/setup-hook.sh
@@ -0,0 +1,13 @@
+addC2ffiDep() {
+    local role_post
+    getHostRoleEnvHook
+
+    if [ -d "$1/include" ]; then
+        export NIX_C2FFI_FLAGS+=" -i $1/include"
+    fi
+}
+
+getTargetRole
+getTargetRoleWrapper
+
+addEnvHooks "$targetOffset" addC2ffiDep
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bff116702190..2b3f70379033 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19319,6 +19319,9 @@ with pkgs;
   swigWithJava = swig;
 
   c2ffi = callPackage ../development/tools/misc/c2ffi { };
+  c2ffiHook = makeSetupHook {
+    name = "c2ffi-hook";
+  } ../development/tools/misc/c2ffi/setup-hook.sh;
 
   c0 = callPackage ../development/compilers/c0 {
     stdenv = if stdenv.isDarwin then gccStdenv else stdenv;
