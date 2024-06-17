From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] poisson-recon: init at 16.04
Date: Mon, 17 Jun 2024 19:20:33 +0000
Message-ID: <320599.patch.f72faf573543@nixpkgs.nixlore.dev>
In-Reply-To: <320599@nixpkgs.nixlore.dev>
References: <320599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320599/commits/f72faf57354381dc985ef1e88417f86194991736
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open3d/package.nix        |  2 +
 pkgs/by-name/po/poisson-recon/package.nix | 49 +++++++++++++++++++++++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/po/poisson-recon/package.nix

diff --git a/pkgs/by-name/op/open3d/package.nix b/pkgs/by-name/op/open3d/package.nix
index 3f7a06761a52..4f495edd20fa 100644
--- a/pkgs/by-name/op/open3d/package.nix
+++ b/pkgs/by-name/op/open3d/package.nix
@@ -28,6 +28,7 @@
   nanoflann,
   nasm,
   pkg-config,
+  poisson-recon,
   qhull,
   stdgpu,
   tbb,
@@ -127,6 +128,7 @@ stdenv.mkDerivation rec {
     libz
     msgpack
     nanoflann
+    poisson-recon
     qhull
     tbb
     tinyobjloader
diff --git a/pkgs/by-name/po/poisson-recon/package.nix b/pkgs/by-name/po/poisson-recon/package.nix
new file mode 100644
index 000000000000..b2c604974bcf
--- /dev/null
+++ b/pkgs/by-name/po/poisson-recon/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libpng,
+  libjpeg,
+  zlib,
+  boost,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "poisson-recon";
+  version = "16.04";
+
+  src = fetchFromGitHub {
+    owner = "mkazhdan";
+    repo = "PoissonRecon";
+    # Commit msg says "Version 16.04", there's just no tag
+    rev = "e04a91d40093dd80669afb07f7d3f586db063ee9";
+    hash = "sha256-vTwU84yFaAwojGMFowf0AoSCNhKHkXL32kNY4WH5goY=";
+  };
+
+  buildInputs = [
+    boost
+    libpng
+    libjpeg
+    zlib
+  ];
+
+  preConfigure = ''
+    for path in "''${pkgsHostTarget[@]}" ; do
+      if [[ -d "$path/include" ]] ; then
+        NIX_CFLAGS_COMPILE+=" -I$path/include"
+      fi
+    done
+    NIX_CFLAGS_COMPILE+=" -I$PWD"
+    NIX_CFLAGS_COMPILE+=" -I$PWD/Src"
+    export NIX_CFLAGS_COMPILE
+  '';
+
+  meta = {
+    description = "Poisson Surface Reconstruction";
+    homepage = "https://github.com/isl-org/Open3D-PoissonRecon";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ SomeoneSerge ];
+    mainProgram = "poisson-recon";
+    platforms = lib.platforms.all;
+  };
+}
