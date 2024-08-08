From: "emily" <ek@kyouma.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] vapoursynth-bm3dcuda: init at 2.14
Date: Thu, 08 Aug 2024 22:34:36 +0000
Message-ID: <333321.patch.ab220714cb41@nixpkgs.nixlore.dev>
In-Reply-To: <333321@nixpkgs.nixlore.dev>
References: <333321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333321/commits/ab220714cb411a44f9cf33fdc65ab73a73f35226
X-GitHub-Login: snaakey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../va/vapoursynth-bm3dcuda/package.nix       | 56 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  5 ++
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/va/vapoursynth-bm3dcuda/package.nix

diff --git a/pkgs/by-name/va/vapoursynth-bm3dcuda/package.nix b/pkgs/by-name/va/vapoursynth-bm3dcuda/package.nix
new file mode 100644
index 000000000000..1ecca3b06743
--- /dev/null
+++ b/pkgs/by-name/va/vapoursynth-bm3dcuda/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  gcc12Stdenv,
+  fetchFromGitHub,
+  cmake,
+  cudaPackages_12_3,
+  vapoursynth,
+  cudaSupport ? true,
+  cpuSupport ? false,
+}:
+
+# gcc13 producdes weird artifacts
+gcc12Stdenv.mkDerivation (finalAttrs: {
+  pname = "vapoursynth-bm3dcuda";
+  version = "2.14";
+
+  src = fetchFromGitHub {
+    owner = "WolframRhodium";
+    repo = "VapourSynth-BM3DCUDA";
+    rev = "refs/tags/R${finalAttrs.version}";
+    hash = "sha256-Vcg1RaV0lOMAK0LCAJBMMeeSC0HoKigHwebzH/AcH2g=";
+  };
+
+  nativeBuildInputs =
+    [ cmake ]
+    ++ lib.optionals cudaSupport [
+      cudaPackages_12_3.cuda_nvcc
+      cudaPackages_12_3.cuda_nvrtc
+    ];
+
+  buildInputs = lib.optionals cudaSupport [ cudaPackages_12_3.cuda_cudart ];
+
+  # Taken from https://github.com/WolframRhodium/VapourSynth-BM3DCUDA/blob/main/.github/workflows/linux.yml
+  preConfigure =
+    ''
+      cmakeFlagsArray+=(${lib.escapeShellArg (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-ffast-math${lib.optionalString cpuSupport " -march=x86-64-v3"}")})
+    ''
+    + lib.optionalString cudaSupport ''
+      cmakeFlagsArray+=(${lib.escapeShellArg (lib.cmakeFeature "CMAKE_CUDA_FLAGS" "--use_fast_math -Wno-deprecated-gpu-targets")})
+    '';
+
+  cmakeFlags = [
+    (lib.cmakeFeature "VAPOURSYNTH_INCLUDE_DIRECTORY" "${vapoursynth}/include/vapoursynth")
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib/vapoursynth")
+    (lib.cmakeBool "ENABLE_CUDA" cudaSupport)
+    (lib.cmakeBool "ENABLE_CPU" cpuSupport)
+  ];
+
+  meta = {
+    description = "Plugin for VapourSynth: bm3dcuda bm3dcpu";
+    homepage = "https://github.com/WolframRhodium/VapourSynth-BM3DCUDA";
+    license = with lib.licenses; [ gpl2Plus ];
+    maintainers = with lib.maintainers; [ snaki ];
+    platforms = with lib.platforms; if cpuSupport then x86_64 else all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d1b6462f590b..afbe228de1f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20020,6 +20020,11 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) ApplicationServices;
   };
 
+  vapoursynth-bm3dcpu = callPackage ../by-name/va/vapoursynth-bm3dcuda/package.nix {
+    cudaSupport = false;
+    cpuSupport = true;
+  };
+
   vapoursynth-editor = libsForQt5.callPackage ../by-name/va/vapoursynth/editor.nix { };
 
   vapoursynth-mvtools = callPackage ../development/libraries/vapoursynth-mvtools { };
