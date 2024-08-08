From: "emily" <ek@kyouma.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] vs-dfttest2: init at 7
Date: Thu, 08 Aug 2024 22:34:44 +0000
Message-ID: <333321.patch.e447ccc568fc@nixpkgs.nixlore.dev>
In-Reply-To: <333321@nixpkgs.nixlore.dev>
References: <333321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333321/commits/e447ccc568fc6c7ecb635b95520766a7813c04c8
X-GitHub-Login: snaakey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vs/vs-dfttest2/package.nix | 77 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         | 12 ++++
 2 files changed, 89 insertions(+)
 create mode 100644 pkgs/by-name/vs/vs-dfttest2/package.nix

diff --git a/pkgs/by-name/vs/vs-dfttest2/package.nix b/pkgs/by-name/vs/vs-dfttest2/package.nix
new file mode 100644
index 000000000000..8c966856f62a
--- /dev/null
+++ b/pkgs/by-name/vs/vs-dfttest2/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  gcc12Stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  cudaPackages_11_8,
+  rocmPackages,
+  vapoursynth,
+  zimg,
+  cudaSupport ? false,
+  rocmSupport ? false,
+  genericVector ? false,
+}:
+
+# Based on project's CI
+gcc12Stdenv.mkDerivation (finalAttrs: {
+  pname = "vs-dfttest2";
+  version = "7";
+
+  src = fetchFromGitHub {
+    fetchSubmodules = true;
+    owner = "AmusementClub";
+    repo = "vs-dfttest2";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-6VFUVdCKSbdhjKBUacQXEN5IyB4crngglAM99h+hGxU=";
+  };
+
+  nativeBuildInputs =
+    [
+      cmake
+      pkg-config
+    ]
+    ++ lib.optionals cudaSupport [
+      cudaPackages_11_8.cuda_nvcc
+      cudaPackages_11_8.cuda_nvrtc
+    ]
+    ++ lib.optionals rocmSupport [ rocmPackages.clr ];
+
+  buildInputs =
+    [
+      vapoursynth
+      zimg
+    ]
+    ++ lib.optionals cudaSupport [
+      cudaPackages_11_8.cuda_cudart
+      cudaPackages_11_8.libcufft
+    ]
+    ++ lib.optionals rocmSupport [
+      rocmPackages.clr
+      rocmPackages.hipfft
+    ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-ffast-math")
+    (lib.cmakeBool "ENABLE_CUDA" cudaSupport)
+    (lib.cmakeBool "ENABLE_HIP" rocmSupport)
+    (lib.cmakeBool "ENABLE_CPU" (!genericVector))
+    (lib.cmakeBool "ENABLE_GCC" genericVector)
+  ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "\''${VS_LIBDIR}" "lib"
+  '';
+
+  meta = {
+    description = "Plugin for VapourSynth: dfttest2";
+    homepage = "https://github.com/AmusementClub/vs-dfttest2";
+    license = with lib.licenses; [
+      gpl3
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ snaki ];
+    platforms = with lib.platforms; if genericVector then all else x86_64;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index afbe228de1f7..897c81e5f754 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20029,6 +20029,18 @@ with pkgs;
 
   vapoursynth-mvtools = callPackage ../development/libraries/vapoursynth-mvtools { };
 
+  vs-dfttest2cuda = callPackage ../by-name/vs/vs-dfttest2/package.nix {
+    cudaSupport = true;
+  };
+
+  vs-dfttest2gcc = callPackage ../by-name/vs/vs-dfttest2/package.nix {
+    genericVector = true;
+  };
+
+  vs-dfttest2hip = callPackage ../by-name/vs/vs-dfttest2/package.nix {
+    rocmSupport = true;
+  };
+
   vmmlib = callPackage ../development/libraries/vmmlib {
     inherit (darwin.apple_sdk.frameworks) Accelerate CoreGraphics CoreVideo;
   };
