From: "Jan Solanti" <jhs@psonet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] pocl: move to by-name
Date: Tue, 17 Oct 2023 22:39:44 +0000
Message-ID: <261736.patch.e0771b7e8e5c@nixpkgs.nixlore.dev>
In-Reply-To: <261736@nixpkgs.nixlore.dev>
References: <261736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261736/commits/e0771b7e8e5c6b5c8b3d707d9e0f4ae8070152af
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pocl/package.nix            | 82 +++++++++++++++++++++
 pkgs/development/libraries/pocl/default.nix | 82 ---------------------
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 82 insertions(+), 84 deletions(-)
 create mode 100644 pkgs/by-name/po/pocl/package.nix
 delete mode 100644 pkgs/development/libraries/pocl/default.nix

diff --git a/pkgs/by-name/po/pocl/package.nix b/pkgs/by-name/po/pocl/package.nix
new file mode 100644
index 000000000000..bb3fdb5f0f07
--- /dev/null
+++ b/pkgs/by-name/po/pocl/package.nix
@@ -0,0 +1,82 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, nix-update-script
+, cmake
+, pkg-config
+, hwloc
+, llvmPackages_16
+, lttng-ust
+, ocl-icd
+, python3
+, runCommand
+, makeWrapper
+}:
+
+let
+  llvmPackages = llvmPackages_16;
+  clang = llvmPackages.clangUseLLVM;
+  # Workaround to make sure libclang finds libgcc.a and libgcc_s.so when
+  # invoked from within libpocl
+  clangWrapped = runCommand "clang-pocl" { nativeBuildInputs = [ makeWrapper ]; } ''
+    mkdir -p $out/bin
+    cp -r ${clang}/bin/* $out/bin/
+    LIBGCC_DIR=$(dirname $(find ${stdenv.cc.cc}/lib/ -name libgcc.a))
+    for F in ${clang}/bin/ld*; do
+      BASENAME=$(basename "$F")
+      rm -f $out/bin/$BASENAME
+      makeWrapper ${clang}/bin/$BASENAME $out/bin/$BASENAME \
+        --add-flags "-L$LIBGCC_DIR" \
+        --add-flags "-L${stdenv.cc.cc.lib}/lib"
+    done
+  '';
+in stdenv.mkDerivation (finalAttrs: {
+  pname = "pocl";
+  version = "4.0";
+
+  src = fetchFromGitHub {
+    owner = "pocl";
+    repo = "pocl";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-Uo4Np4io1s/NMK+twX36PLBFP0j5j/0NkkBvS2Zv9ng=";
+  };
+
+  cmakeFlags = [
+    "-DKERNELLIB_HOST_CPU_VARIANTS=distro"
+    # avoid the runtime linker pulling in a different llvm e.g. from graphics drivers
+    "-DLLVM_STATIC=ON"
+    "-DENABLE_POCL_BUILDING=OFF"
+    "-DPOCL_ICD_ABSOLUTE_PATH=ON"
+    "-DENABLE_ICD=ON"
+    "-DCLANG=${clangWrapped}/bin/clang"
+    "-DCLANGXX=${clangWrapped}/bin/clang++"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    clangWrapped
+    python3
+  ];
+
+  buildInputs = [
+    hwloc
+    llvmPackages.llvm
+    llvmPackages.libclang
+    lttng-ust
+    ocl-icd
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "A portable open source (MIT-licensed) implementation of the OpenCL standard";
+    homepage = "http://portablecl.org";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      jansol
+      xddxdd
+    ];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+})
diff --git a/pkgs/development/libraries/pocl/default.nix b/pkgs/development/libraries/pocl/default.nix
deleted file mode 100644
index bb3fdb5f0f07..000000000000
--- a/pkgs/development/libraries/pocl/default.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, nix-update-script
-, cmake
-, pkg-config
-, hwloc
-, llvmPackages_16
-, lttng-ust
-, ocl-icd
-, python3
-, runCommand
-, makeWrapper
-}:
-
-let
-  llvmPackages = llvmPackages_16;
-  clang = llvmPackages.clangUseLLVM;
-  # Workaround to make sure libclang finds libgcc.a and libgcc_s.so when
-  # invoked from within libpocl
-  clangWrapped = runCommand "clang-pocl" { nativeBuildInputs = [ makeWrapper ]; } ''
-    mkdir -p $out/bin
-    cp -r ${clang}/bin/* $out/bin/
-    LIBGCC_DIR=$(dirname $(find ${stdenv.cc.cc}/lib/ -name libgcc.a))
-    for F in ${clang}/bin/ld*; do
-      BASENAME=$(basename "$F")
-      rm -f $out/bin/$BASENAME
-      makeWrapper ${clang}/bin/$BASENAME $out/bin/$BASENAME \
-        --add-flags "-L$LIBGCC_DIR" \
-        --add-flags "-L${stdenv.cc.cc.lib}/lib"
-    done
-  '';
-in stdenv.mkDerivation (finalAttrs: {
-  pname = "pocl";
-  version = "4.0";
-
-  src = fetchFromGitHub {
-    owner = "pocl";
-    repo = "pocl";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-Uo4Np4io1s/NMK+twX36PLBFP0j5j/0NkkBvS2Zv9ng=";
-  };
-
-  cmakeFlags = [
-    "-DKERNELLIB_HOST_CPU_VARIANTS=distro"
-    # avoid the runtime linker pulling in a different llvm e.g. from graphics drivers
-    "-DLLVM_STATIC=ON"
-    "-DENABLE_POCL_BUILDING=OFF"
-    "-DPOCL_ICD_ABSOLUTE_PATH=ON"
-    "-DENABLE_ICD=ON"
-    "-DCLANG=${clangWrapped}/bin/clang"
-    "-DCLANGXX=${clangWrapped}/bin/clang++"
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    clangWrapped
-    python3
-  ];
-
-  buildInputs = [
-    hwloc
-    llvmPackages.llvm
-    llvmPackages.libclang
-    lttng-ust
-    ocl-icd
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = with lib; {
-    description = "A portable open source (MIT-licensed) implementation of the OpenCL standard";
-    homepage = "http://portablecl.org";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      jansol
-      xddxdd
-    ];
-    platforms = platforms.linux ++ platforms.darwin;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 616328d39ff0..30fde6924b01 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23647,8 +23647,6 @@ with pkgs;
 
   plib = callPackage ../development/libraries/plib { };
 
-  pocl = callPackage ../development/libraries/pocl { };
-
   poco = callPackage ../development/libraries/poco { };
 
   podofo = callPackage ../development/libraries/podofo { };
