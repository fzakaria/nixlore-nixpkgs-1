From: "Locochoco" <ivanrwpf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basalt-monado: init at 0-unstable-2024-06-21
Date: Mon, 11 Mar 2024 20:39:42 +0000
Message-ID: <295107.patch.f3d063820018@nixpkgs.nixlore.dev>
In-Reply-To: <295107@nixpkgs.nixlore.dev>
References: <295107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295107/commits/f3d063820018405efbf3806dfd133f2264e83f3d
X-GitHub-Login: loco-choco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/basalt-monado/package.nix | 78 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  6 ++
 2 files changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/ba/basalt-monado/package.nix

diff --git a/pkgs/by-name/ba/basalt-monado/package.nix b/pkgs/by-name/ba/basalt-monado/package.nix
new file mode 100644
index 000000000000..cc031c9aa7b5
--- /dev/null
+++ b/pkgs/by-name/ba/basalt-monado/package.nix
@@ -0,0 +1,78 @@
+{
+  autoPatchelfHook,
+  boost,
+  bzip2,
+  cereal,
+  cmake,
+  eigen,
+  extra-cmake-modules,
+  fetchFromGitLab,
+  fmt,
+  freeglut,
+  glew,
+  lib,
+  libepoxy,
+  libGL,
+  lz4,
+  magic-enum,
+  nix-update-script,
+  opencv,
+  pkg-config,
+  stdenv,
+  tbb,
+  xorg,
+}:
+stdenv.mkDerivation {
+  pname = "basalt-monado";
+  version = "0-unstable-2024-06-21";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "mateosss";
+    repo = "basalt";
+    rev = "385c161f35720df3a6c606054565f9d49a1c5787";
+    hash = "sha256-+2/pc2OWDwE04xPcfHL5GGyhQ1ZTN6o7cCNAilDgd2Y=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    cmake
+    extra-cmake-modules
+    pkg-config
+  ];
+
+  buildInputs = [
+    boost
+    bzip2
+    cereal
+    eigen
+    fmt
+    freeglut
+    glew
+    libepoxy
+    libGL
+    lz4
+    magic-enum
+    opencv
+    tbb
+    xorg.libX11
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BASALT_INSTANTIATIONS_DOUBLE" false)
+    (lib.cmakeBool "BUILD_TESTS" false)
+    (lib.cmakeFeature "EIGEN_ROOT" "${eigen}/include/eigen3")
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A fork of Basalt improved for tracking XR devices with Monado";
+    homepage = "https://gitlab.freedesktop.org/mateosss/basalt";
+    license = lib.licenses.bsd3;
+    mainProgram = "basalt_vio";
+    maintainers = [ lib.maintainers.locochoco ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7e871887f3ec..fd43b2fa8d8d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -326,6 +326,12 @@ with pkgs;
 
   banana-accounting = callPackage ../applications/office/banana-accounting { };
 
+  basalt-monado = callPackage ../by-name/ba/basalt-monado/package.nix {
+    tbb = tbb_2021_11;
+    cereal = cereal_1_3_2;
+    opencv = opencv.override { enableGtk3 = true; };
+  };
+
   beebeep = libsForQt5.callPackage ../applications/office/beebeep { };
 
   beeper = callPackage ../applications/networking/instant-messengers/beeper { };
