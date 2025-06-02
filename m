From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jpegli: init at 0-unstable-2025-02-11
Date: Mon, 02 Jun 2025 03:52:25 +0000
Message-ID: <413118.patch.73512d9238eb@nixpkgs.nixlore.dev>
In-Reply-To: <413118@nixpkgs.nixlore.dev>
References: <413118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413118/commits/73512d9238eba016699cb3a050d4c894449f73dd
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jp/jpegli/package.nix | 84 ++++++++++++++++++++++++++++++
 1 file changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/jp/jpegli/package.nix

diff --git a/pkgs/by-name/jp/jpegli/package.nix b/pkgs/by-name/jp/jpegli/package.nix
new file mode 100644
index 000000000000..c8ed3e99cca3
--- /dev/null
+++ b/pkgs/by-name/jp/jpegli/package.nix
@@ -0,0 +1,84 @@
+{
+  stdenv,
+  lib,
+  asciidoc,
+  brotli,
+  cmake,
+  fetchFromGitHub,
+  giflib,
+  gtest,
+  lcms2,
+  libjpeg,
+  libhwy,
+  libpng,
+  ninja,
+  openexr,
+  pkg-config,
+  python3,
+  unstableGitUpdater,
+}:
+stdenv.mkDerivation {
+  pname = "jpegli";
+  version = "0-unstable-2025-02-11";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "jpegli";
+    rev = "bc19ca2393f79bfe0a4a9518f77e4ad33ce1ab7a";
+    hash = "sha256-8th+QHLOoAIbSJwFyaBxUXoCXwj7K7rgg/cCK7LgOb0=";
+    fetchSubmodules = true;
+  };
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  nativeBuildInputs = [
+    asciidoc
+    cmake
+    gtest
+    ninja
+    pkg-config
+    python3
+  ];
+
+  buildInputs = [
+    brotli
+    giflib
+    lcms2
+    libhwy
+    libjpeg
+    libpng
+    openexr
+  ];
+
+  cmakeFlags = [
+    "-DJPEGXL_ENABLE_JPEGLI_LIBJPEG=No"
+    "-DJPEGXL_BUNDLE_LIBPNG=No"
+    "-DJPEGXL_FORCE_SYSTEM_BROTLI=Yes"
+    "-DJPEGXL_FORCE_SYSTEM_GTEST=Yes"
+    "-DJPEGXL_FORCE_SYSTEM_LCMS2=Yes"
+    "-DJPEGXL_FORCE_SYSTEM_HWY=Yes"
+    # Enable hardware-dependent optimizations
+    "-DJPEGXL_ENABLE_SIZELESS_VECTORS=Yes"
+    "-DJPEGXL_ENABLE_AVX512=Yes"
+    "-DJPEGXL_ENABLE_AVX512_SPR=Yes"
+    "-DJPEGXL_ENABLE_AVX512_ZEN4=Yes"
+  ];
+
+  doCheck = true;
+
+  passthru = {
+    updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+  };
+
+  meta = {
+    description = "Improved JPEG encoder and decoder implementation";
+    homepage = "https://github.com/google/jpegli";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ jwillikers ];
+    mainProgram = "cjpegli";
+  };
+}
