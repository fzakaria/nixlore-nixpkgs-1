From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] viskores: init at 1.0.0
Date: Thu, 03 Jul 2025 20:34:05 +0000
Message-ID: <422203.patch.c160b5d3519b@nixpkgs.nixlore.dev>
In-Reply-To: <422203@nixpkgs.nixlore.dev>
References: <422203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422203/commits/c160b5d3519b29ee39d8171700f26e67703540f0
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/viskores/package.nix | 68 ++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/vi/viskores/package.nix

diff --git a/pkgs/by-name/vi/viskores/package.nix b/pkgs/by-name/vi/viskores/package.nix
new file mode 100644
index 000000000000..9eef56ce5b04
--- /dev/null
+++ b/pkgs/by-name/vi/viskores/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch2,
+  cmake,
+  ninja,
+  llvmPackages,
+  tbb,
+  mpi,
+  mpiSupport ? true,
+  testers,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "viskores";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "viskores";
+    repo = "viskores";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jKuDM/NPfbMIfNpDNsDpmXdKuVobsr3s9+iht1zBLvI=";
+  };
+
+  patches = [
+    # https://github.com/Viskores/viskores/pull/137
+    (fetchpatch2 {
+      url = "https://github.com/Viskores/viskores/commit/36bf609511adb5530e6952bc14daefeafdf4ab11.patch?full_index=1";
+      hash = "sha256-SKmgVZhkCk1/X17dLXZ8ceF9Pq1Kkc2sXuFdrvotsdo=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  propagatedBuildInputs =
+    [
+      tbb
+    ]
+    ++ lib.optional mpiSupport mpi
+    ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;
+
+  cmakeFlags = [
+    (lib.cmakeBool "Viskores_ENABLE_OPENMP" true)
+    (lib.cmakeBool "Viskores_ENABLE_TBB" true)
+    (lib.cmakeBool "Viskores_ENABLE_MPI" mpiSupport)
+    (lib.cmakeBool "Viskores_USE_DEFAULT_TYPES_FOR_VTK" true)
+    (lib.cmakeFeature "Viskores_INSTALL_INCLUDE_DIR" "include")
+    (lib.cmakeFeature "Viskores_INSTALL_CONFIG_DIR" "lib/cmake/viskores")
+    (lib.cmakeFeature "Viskores_INSTALL_SHARE_DIR" "share/viskores")
+  ];
+
+  passthru.tests.cmake-config = testers.hasCmakeConfigModules {
+    moduleNames = [ "Viskores" ];
+    package = finalAttrs.finalPackage;
+  };
+
+  meta = {
+    description = "Visualization library for many-threaded devices";
+    homepage = "https://github.com/Viskores/viskores";
+    changelog = "https://github.com/Viskores/viskores/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [ bsd3 ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+})
