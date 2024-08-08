From: "emily" <ek@kyouma.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] vs-nlm-cuda: init at 1
Date: Thu, 08 Aug 2024 22:34:41 +0000
Message-ID: <333321.patch.1bf2c5682fef@nixpkgs.nixlore.dev>
In-Reply-To: <333321@nixpkgs.nixlore.dev>
References: <333321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333321/commits/1bf2c5682fef81c80936dc2252911d368ce8c659
X-GitHub-Login: snaakey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vs/vs-nlm-cuda/package.nix | 52 +++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/vs/vs-nlm-cuda/package.nix

diff --git a/pkgs/by-name/vs/vs-nlm-cuda/package.nix b/pkgs/by-name/vs/vs-nlm-cuda/package.nix
new file mode 100644
index 000000000000..7adf99f13219
--- /dev/null
+++ b/pkgs/by-name/vs/vs-nlm-cuda/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  gcc12Stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  cudaPackages_11_8,
+  vapoursynth,
+  zimg,
+}:
+
+gcc12Stdenv.mkDerivation (finalAttrs: {
+  pname = "vs-nlm-cuda";
+  version = "1";
+
+  src = fetchFromGitHub {
+    owner = "AmusementClub";
+    repo = "vs-nlm-cuda";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-VxIe3ec0Hxgcd6HTDbZ9zx6Ss0H2eOtRVLq1ftIwRPY=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    cudaPackages_11_8.cuda_nvcc
+    cudaPackages_11_8.cuda_nvrtc
+  ];
+
+  buildInputs = [
+    cudaPackages_11_8.cuda_cudart
+    vapoursynth
+    zimg
+  ];
+
+  preConfigure = ''
+    cmakeFlagsArray=(${lib.escapeShellArg (lib.cmakeFeature "CMAKE_CUDA_FLAGS" "--use_fast_math -Wno-deprecated-gpu-targets")})
+  '';
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "\''${VS_LIBDIR}" "lib"
+  '';
+
+  meta = {
+    description = "Plugin for VapourSynth: vs-nlm-cuda";
+    homepage = "https://github.com/AmusementClub/vs-nlm-cuda";
+    license = with lib.licenses; [ gpl3 ];
+    maintainers = with lib.maintainers; [ snaki ];
+    platforms = lib.platforms.all;
+  };
+})
