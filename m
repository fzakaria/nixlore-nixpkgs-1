From: "Seong-Heon Jung" <castlehoneyjung@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] add mlton version 20241230
Date: Sun, 08 Jun 2025 11:32:31 +0000
Message-ID: <414990.patch.50117cf25112@nixpkgs.nixlore.dev>
In-Reply-To: <414990@nixpkgs.nixlore.dev>
References: <414990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414990/commits/50117cf2511286d17f8ed15dd00c761f176da59d
X-GitHub-Login: Forthoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/mlton/20241230-binary.nix       | 98 +++++++++++++++++++
 pkgs/development/compilers/mlton/default.nix  | 11 ++-
 2 files changed, 107 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/compilers/mlton/20241230-binary.nix

diff --git a/pkgs/development/compilers/mlton/20241230-binary.nix b/pkgs/development/compilers/mlton/20241230-binary.nix
new file mode 100644
index 000000000000..662fe4df4f4d
--- /dev/null
+++ b/pkgs/development/compilers/mlton/20241230-binary.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  patchelf,
+  bash,
+  gmp,
+}:
+let
+  dynamic-linker = stdenv.cc.bintools.dynamicLinker;
+  pname = "mlton";
+  version = "20241230";
+  link =
+    { arch, os }:
+    "https://github.com/MLton/mlton/releases/download/on-${version}-release/${pname}-${version}-1.${arch}-${os}.tgz";
+in
+stdenv.mkDerivation {
+  inherit pname version;
+  src =
+    if stdenv.hostPlatform.system == "x86_64-linux" then
+      (fetchurl {
+        url = link {
+          arch = "amd64";
+          os = "linux.ubuntu-24.04_glibc2.39";
+        };
+        hash = "sha256-ldXnjHcWGu77LP9WL6vTC6FngzhxPFAUflAA+bpIFZM=";
+      })
+    else if stdenv.hostPlatform.system == "aarch64-linux" then
+      (fetchurl {
+        url = link {
+          arch = "arm64";
+          os = "linux.ubuntu-24.04-arm_glibc2.39";
+        };
+        hash = "sha256-rn65t253SfUShAM3kXiLQJHT7JS7EO3fAPB23LWIwfc=";
+      })
+    else if stdenv.hostPlatform.system == "x86_64-darwin" then
+      (fetchurl {
+        url = link {
+          arch = "amd64";
+          os = "darwin.macos-13_gmp-static";
+        };
+        sha256 = "sha256-fW0hqjrWUcy+PIN8WHb1r4EYgfuwF9Zz3q7f2ZtxOi0=";
+      })
+    else if stdenv.hostPlatform.system == "aarch64-darwin" then
+      (fetchurl {
+        url = link {
+          arch = "arm64";
+          os = "darwin.macos-15_gmp-static";
+        };
+        hash = "sha256-xhFP2plFjP/mbLz1CNtlZzkm0Kx6twfD/Dmn79Vj908=";
+      })
+    else
+      throw "Architecture not supported";
+
+  buildInputs = [
+    bash
+    gmp
+  ];
+  nativeBuildInputs = lib.optional stdenv.hostPlatform.isLinux patchelf;
+  strictDeps = true;
+
+  buildPhase = ''
+    make update \
+      CC="$(type -p cc)" \
+      WITH_GMP_INC_DIR="${gmp.dev}/include" \
+      WITH_GMP_LIB_DIR="${gmp}/lib"
+  '';
+
+  installPhase = ''
+    make install PREFIX=$out
+  '';
+
+  postFixup =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      patchelf --set-interpreter ${dynamic-linker} $out/lib/mlton/mlton-compile
+      patchelf --set-rpath ${gmp}/lib $out/lib/mlton/mlton-compile
+
+      for e in mllex mlnlffigen mlprof mlyacc; do
+        patchelf --set-interpreter ${dynamic-linker} $out/bin/$e
+        patchelf --set-rpath ${gmp}/lib $out/bin/$e
+      done
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      install_name_tool -change \
+        /opt/local/lib/libgmp.10.dylib \
+        ${gmp}/lib/libgmp.10.dylib \
+        $out/lib/mlton/mlton-compile
+
+      for e in mllex mlnlffigen mlprof mlyacc; do
+        install_name_tool -change \
+          /opt/local/lib/libgmp.10.dylib \
+          ${gmp}/lib/libgmp.10.dylib \
+          $out/bin/$e
+      done
+    '';
+
+  meta = import ./meta.nix;
+}
diff --git a/pkgs/development/compilers/mlton/default.nix b/pkgs/development/compilers/mlton/default.nix
index a74d1d85455b..782e07754c17 100644
--- a/pkgs/development/compilers/mlton/default.nix
+++ b/pkgs/development/compilers/mlton/default.nix
@@ -4,6 +4,8 @@ rec {
   mlton20130715 = callPackage ./20130715.nix { };
 
   mlton20180207Binary = callPackage ./20180207-binary.nix { };
+  mlton20210117Binary = callPackage ./20210117-binary.nix { };
+  mlton20241230Binary = callPackage ./20241230-binary.nix { };
 
   mlton20180207 = callPackage ./from-git-source.nix {
     mltonBootstrap = mlton20180207Binary;
@@ -12,8 +14,6 @@ rec {
     sha256 = "00rdd2di5x1dzac64il9z05m3fdzicjd3226wwjyynv631jj3q2a";
   };
 
-  mlton20210117Binary = callPackage ./20210117-binary.nix { };
-
   mlton20210117 = callPackage ./from-git-source.nix {
     mltonBootstrap = mlton20210117Binary;
     version = "20210117";
@@ -21,6 +21,13 @@ rec {
     sha256 = "sha256-rqL8lnzVVR+5Hc7sWXK8dCXN92dU76qSoii3/4StODM=";
   };
 
+  mlton20241230 = callPackage ./from-git-source.nix {
+    mltonBootstrap = mlton20241230Binary;
+    version = "20241230";
+    rev = "on-20241230-release";
+    sha256 = "sha256-gJUzav2xH8C4Vy5FuqN73Z6lPMSPQgJApF8LgsJXRWo=";
+  };
+
   mltonHEAD = callPackage ./from-git-source.nix {
     mltonBootstrap = mlton20210117Binary;
     version = "HEAD";
