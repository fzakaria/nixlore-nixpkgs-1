From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] visp: init at 3.6.0
Date: Fri, 09 Aug 2024 14:45:37 +0000
Message-ID: <333473.patch.83717a8dfed4@nixpkgs.nixlore.dev>
In-Reply-To: <333473@nixpkgs.nixlore.dev>
References: <333473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333473/commits/83717a8dfed470ab1fa9ab6db9dcfbf91f81a495
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
---
 pkgs/by-name/vi/visp/package.nix | 104 +++++++++++++++++++++++++++++++
 1 file changed, 104 insertions(+)
 create mode 100644 pkgs/by-name/vi/visp/package.nix

diff --git a/pkgs/by-name/vi/visp/package.nix b/pkgs/by-name/vi/visp/package.nix
new file mode 100644
index 000000000000..f25562d4ba2a
--- /dev/null
+++ b/pkgs/by-name/vi/visp/package.nix
@@ -0,0 +1,104 @@
+{
+  cmake,
+  coin3d,
+  darwin,
+  doxygen,
+  eigen,
+  fetchFromGitHub,
+  fetchpatch,
+  lapack,
+  lib,
+  libdc1394,
+  libdmtx,
+  libglvnd,
+  libjpeg, # this is libjpeg-turbo
+  libpng,
+  librealsense,
+  libxml2,
+  libX11,
+  nlohmann_json,
+  #ogre,
+  openblas,
+  opencv,
+  pkg-config,
+  python3Packages,
+  stdenv,
+  texliveSmall,
+  v4l-utils,
+  xorg,
+  zbar,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "visp";
+  version = "3.6.0";
+
+  src = fetchFromGitHub {
+    owner = "lagadic";
+    repo = "visp";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-m5Tmr+cZab7eSjmbXb8HpJpFHb0UYFTyimY+CkfBIAo=";
+  };
+
+  patches = [
+    # fix for absolute install paths
+    # this was merged upstream, and can be removed on next release
+    (fetchpatch {
+      url = "https://github.com/lagadic/visp/pull/1416/commits/fdda5620389badee998fe1926ddd3b46f7a6bcd8.patch";
+      hash = "sha256-W3vvBdQdp59WAMjuucNoWI0eCyPHjWerl7VCNcPVvzI=";
+    })
+
+    # fix for opencv new Universal Intrinsic API
+    # this was merged upstream, and can be removed on next release
+    (fetchpatch {
+      url = "https://github.com/lagadic/visp/pull/1310/commits/9ed0300507e13dddd83fd62a799f5039025ea44e.patch";
+      hash = "sha256-xrJ7B/8mEfi9dM/ToMr6vCAwX/FMw+GA/W0zFYgT32s=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    doxygen
+    pkg-config
+    texliveSmall
+  ];
+
+  buildInputs =
+    [
+      eigen
+      lapack
+      libdc1394
+      libdmtx
+      libglvnd
+      libjpeg
+      libpng
+      librealsense
+      libX11
+      libxml2
+      nlohmann_json
+      #ogre
+      openblas
+      opencv
+      python3Packages.numpy
+      xorg.libpthreadstubs
+      zbar
+      zlib
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      coin3d
+      v4l-utils
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.IOKit ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Open Source Visual Servoing Platform";
+    homepage = "https://visp.inria.fr";
+    changelog = "https://github.com/lagadic/visp/blob/v${finalAttrs.version}/ChangeLog.txt";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ nim65s ];
+    platforms = lib.platforms.unix;
+  };
+})
