From: =?utf-8?q?Th=C3=A9o_Bori?= <theo1.bori@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thtk: init at 12-unstable-2026-10-08
Date: Fri, 29 Nov 2024 15:39:51 +0000
Message-ID: <360147.patch.eaf6b8d11099@nixpkgs.nixlore.dev>
In-Reply-To: <360147@nixpkgs.nixlore.dev>
References: <360147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360147/commits/eaf6b8d11099a416eec0b5c1a9fd281cc1920bf5
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thtk/package.nix | 76 ++++++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/th/thtk/package.nix

diff --git a/pkgs/by-name/th/thtk/package.nix b/pkgs/by-name/th/thtk/package.nix
new file mode 100644
index 000000000000..fcb330a0eeff
--- /dev/null
+++ b/pkgs/by-name/th/thtk/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  flex,
+  bison,
+  pkg-config,
+  zlib,
+  libpng,
+  unstableGitUpdater,
+  validatePkgConfig,
+  testers,
+}:
+let
+  thtypes = fetchFromGitHub {
+    owner = "thpatch";
+    repo = "thtypes";
+    rev = "29ed7d6e1db555ad15fd29edcc0763754ad5b764";
+    hash = "sha256-j3lrToLuS7SbzzdL3/8uB0nL1z04GtmfmKIC/v37jwI=";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "thtk";
+  version = "12-unstable-2026-10-08";
+
+  src = fetchFromGitHub {
+    owner = "thpatch";
+    repo = "thtk";
+    rev = "917a3d3858850f01276b7fb5b9327e2c24d27d5b";
+    hash = "sha256-cdOA66RRNRvE+LwbdEmKO7KYGQEQRGZ2OwWUHL0KwPU=";
+  };
+
+  # Required header files for the build phase
+  env.NIX_CFLAGS_COMPILE = "-I${thtypes}";
+
+  nativeBuildInputs = [
+    cmake
+    bison
+    flex
+    pkg-config
+    validatePkgConfig
+  ];
+
+  buildInputs = [
+    zlib
+    libpng
+    flex
+    bison
+  ];
+
+  passthru = {
+    updateScript = unstableGitUpdater { };
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
+
+  cmakeFlags = [
+    (lib.cmakeBool "WITH_LIBPNG_SOURCE" false)
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Touhou Toolkit";
+    homepage = "https://github.com/thpatch/thtk";
+    changelog = "https://github.com/thpatch/thtk/releases";
+    license = lib.licenses.bsd2;
+    pkgConfigModules = [ "thtk" ];
+    platforms = with lib.platforms; linux ++ windows;
+    maintainers = with lib.maintainers; [
+      theobori
+      pagedMov
+    ];
+  };
+})
