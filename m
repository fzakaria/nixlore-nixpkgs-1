From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qv2ray: drop
Date: Tue, 03 Jun 2025 12:32:12 +0000
Message-ID: <413574.patch.5c453a33dd17@nixpkgs.nixlore.dev>
In-Reply-To: <413574@nixpkgs.nixlore.dev>
References: <413574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413574/commits/5c453a33dd17f33cbbf787c1ac90453237084c9d
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/qv2ray/default.nix             | 90 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 1 insertion(+), 92 deletions(-)
 delete mode 100644 pkgs/applications/networking/qv2ray/default.nix

diff --git a/pkgs/applications/networking/qv2ray/default.nix b/pkgs/applications/networking/qv2ray/default.nix
deleted file mode 100644
index 2e570937f2d7..000000000000
--- a/pkgs/applications/networking/qv2ray/default.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{
-  lib,
-  stdenv,
-  mkDerivation,
-  fetchFromGitHub,
-  symlinkJoin,
-  qttools,
-  cmake,
-  grpc,
-  protobuf_21,
-  openssl,
-  pkg-config,
-  c-ares,
-  libGL,
-  zlib,
-  curl,
-  v2ray,
-  v2ray-geoip,
-  v2ray-domain-list-community,
-  assets ? [
-    v2ray-geoip
-    v2ray-domain-list-community
-  ],
-}:
-
-mkDerivation rec {
-  pname = "qv2ray";
-  version = "unstable-2023-07-11";
-
-  src = fetchFromGitHub {
-    owner = "Qv2ray";
-    repo = "Qv2ray";
-    rev = "b3080564809dd8aef864a54ca1b79f0984fe986b";
-    hash = "sha256-LwBjuX5x3kQcdEfPLEirWpkMqOigkhNoh/VNmBfPAzw=";
-    fetchSubmodules = true;
-  };
-
-  postPatch = lib.optionals stdenv.hostPlatform.isDarwin ''
-    substituteInPlace cmake/platforms/macos.cmake \
-      --replace \''${QV2RAY_QtX_DIR}/../../../bin/macdeployqt macdeployqt
-  '';
-
-  assetsDrv = symlinkJoin {
-    name = "v2ray-assets";
-    paths = assets;
-  };
-
-  cmakeFlags = [
-    "-DQV2RAY_DISABLE_AUTO_UPDATE=on"
-    "-DQV2RAY_USE_V5_CORE=on"
-    "-DQV2RAY_TRANSLATION_PATH=${placeholder "out"}/share/qv2ray/lang"
-    "-DQV2RAY_DEFAULT_VASSETS_PATH='${assetsDrv}/share/v2ray'"
-    "-DQV2RAY_DEFAULT_VCORE_PATH='${v2ray}/bin/v2ray'"
-  ];
-
-  preConfigure = ''
-    export _QV2RAY_BUILD_INFO_="Qv2ray Nixpkgs"
-    export _QV2RAY_BUILD_EXTRA_INFO_="(Nixpkgs build) nixpkgs"
-  '';
-
-  buildInputs = [
-    libGL
-    zlib
-    grpc
-    protobuf_21
-    openssl
-    c-ares
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    qttools
-    curl
-  ];
-
-  meta = with lib; {
-    description = "GUI frontend to v2ray";
-    homepage = "https://github.com/Qv2ray/Qv2ray";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [
-      poscat
-      rewine
-    ];
-    platforms = platforms.all;
-    # never built on aarch64-darwin, x86_64-darwin since update to unstable-2022-09-25
-    broken = stdenv.hostPlatform.isDarwin;
-    mainProgram = "qv2ray";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 761f9ec1c342..ea7d4b8ab083 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1640,6 +1640,7 @@ mapAliases {
   quicklispPackagesGCL = throw "Lisp packages have been redesigned. See 'lisp-modules' in the nixpkgs manual."; # Added 2024-05-07
   quicklispPackagesSBCL = throw "Lisp packages have been redesigned. See 'lisp-modules' in the nixpkgs manual."; # Added 2024-05-07
   quickserve = throw "'quickserve' has been removed because its upstream is unavailable"; # Added 2025-05-10
+  qv2ray = throw "'qv2ray' has been removed as it was unmaintained"; # Added 2025-06-03
   qxw = throw "'qxw' has been removed due to lack of maintenance upstream. Consider using 'crosswords' instead"; # Added 2024-10-19
 
   ### R ###
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9b4db4c33be0..a1de21d47472 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9485,8 +9485,6 @@ with pkgs;
     }
   );
 
-  qv2ray = libsForQt5.callPackage ../applications/networking/qv2ray { };
-
   readline = readline82;
 
   readline70 = callPackage ../development/libraries/readline/7.0.nix { };
