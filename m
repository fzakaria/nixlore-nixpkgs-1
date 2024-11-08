From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] this is going to take a lot :|
Date: Fri, 08 Nov 2024 23:57:55 +0000
Message-ID: <354643.patch.6b61d3823f04@nixpkgs.nixlore.dev>
In-Reply-To: <354643@nixpkgs.nixlore.dev>
References: <354643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354643/commits/6b61d3823f0427395e4dbf3c628516aeb3d335a3
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/st/stardust-xr-server/package.nix | 85 +++++++++++++++++--
 1 file changed, 76 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/st/stardust-xr-server/package.nix b/pkgs/by-name/st/stardust-xr-server/package.nix
index 52e40f500173..d182b626d35e 100644
--- a/pkgs/by-name/st/stardust-xr-server/package.nix
+++ b/pkgs/by-name/st/stardust-xr-server/package.nix
@@ -1,13 +1,20 @@
 {
   lib,
+  stdenvNoCC,
   fetchFromGitHub,
+  fetchzip,
+  autoPatchelfHook,
   nix-update-script,
   rustPlatform,
   cmake,
   cpm-cmake,
   fontconfig,
+  llvmPackages,
+  libXau,
+  libXdmcp,
   libGL,
   libxkbcommon,
+  libclang,
   mesa,
   openxr-loader,
   pkg-config,
@@ -34,28 +41,88 @@ rustPlatform.buildRustPackage rec {
     };
   };
 
+  # CPM sucks soo much
+  buildFeatures = [ "local_deps" ];
+  env = {
+    FORCE_LOCAL_DEPS = true;
+    CPM_LOCAL_PACKAGES_ONLY = true;
+    CPM_SOURCE_CACHE = "./build";
+    CPM_USE_LOCAL_PACKAGES = true;
+    CPM_DOWNLOAD_ALL = false;
+
+    DEP_MESHOPTIMIZER_SOURCE = fetchFromGitHub {
+      name = "meshoptimizer-source";
+      owner = "zeux";
+      repo = "meshoptimizer";
+      rev = "c21d3be6ddf627f8ca852ba4b6db9903b0557858";
+      hash = "sha256-QCxpM2g8WtYSZHkBzLTJNQ/oHb5j/n9rjaVmZJcCZIA=";
+    };
+    DEP_BASIS_UNIVERSAL_SOURCE = fetchFromGitHub {
+      name = "basis_universal-source";
+      owner = "BinomialLLC";
+      repo = "basis_universal";
+      rev = "900e40fb5d2502927360fe2f31762bdbb624455f";
+      hash = "sha256-zBRAXgG5Fi6+5uPQCI/RCGatY6O4ELuYBoKrPNn4K+8=";
+    };
+    DEP_SK_GPU_SOURCE = stdenvNoCC.mkDerivation {
+      name = "sk_gpu-source";
+
+      src = fetchzip {
+        name = "sk_gpu-source-raw";
+        url = "https://github.com/StereoKit/sk_gpu/releases/download/v2024.8.16/sk_gpu.v2024.8.16.zip";
+        stripRoot = false;
+        hash = "sha256-NeFvmCP2JII9jZfO5fj0yAWXutXAU2H6levTpyC5rpo=";
+      };
+
+      postPatch = ''
+        chmod -R 755 tools/*
+      '';
+
+      dontConfigure = true;
+      dontBuild = true;
+
+      nativeBuildInputs = [
+        autoPatchelfHook
+      ];
+
+      installPhase = ''
+        runHook preInstall
+
+        mkdir -p $out
+        cp -R . $out
+
+        runHook postInstall
+      '';
+    };
+
+    LIBCLANG_PATH = "${libclang.lib}/lib";
+  };
+
+  postPatch = ''
+    sk=$(echo $cargoDepsCopy/stereokit-rust-*/StereoKit)
+    install -D ${cpm-cmake}/share/cpm/CPM.cmake $sk/build/cpm/CPM_0.38.7.cmake
+    ln -s $DEP_SK_GPU_SOURCE $sk/sk_gpu
+  '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
-    rustPlatform.bindgenHook
+    llvmPackages.libcxxClang
   ];
 
   buildInputs = [
     fontconfig
     libGL
+    libXau
+    libXdmcp
     libxkbcommon
     mesa
-    openxr-loader
-    xorg.libX11
+    openxr-loader.dev
+    xorg.libX11.dev
+    xorg.libXft
     xorg.libXfixes
   ];
 
-  CPM_SOURCE_CACHE = "./build";
-
-  postPatch = ''
-    install -D ${cpm-cmake}/share/cpm/CPM.cmake $(echo $cargoDepsCopy/stereokit-sys-*/StereoKit)/build/cpm/CPM_0.32.2.cmake
-  '';
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
