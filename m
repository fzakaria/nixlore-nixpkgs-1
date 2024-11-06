From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] como: init at 0.3.0
Date: Wed, 06 Nov 2024 12:47:28 +0000
Message-ID: <354009.patch.e31dab2755a1@nixpkgs.nixlore.dev>
In-Reply-To: <354009@nixpkgs.nixlore.dev>
References: <354009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354009/commits/e31dab2755a1d0550ccd102f25400c9624b5cb34
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/como/package.nix | 108 +++++++++++++++++++++++++++++++
 1 file changed, 108 insertions(+)
 create mode 100644 pkgs/by-name/co/como/package.nix

diff --git a/pkgs/by-name/co/como/package.nix b/pkgs/by-name/co/como/package.nix
new file mode 100644
index 000000000000..92e348015be3
--- /dev/null
+++ b/pkgs/by-name/co/como/package.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  pkg-config,
+  python3,
+  kdePackages,
+
+  libepoxy,
+  libinput,
+  wayland,
+  pixman,
+  wlroots,
+  freetype,
+  fontconfig,
+  wrapland,
+  xwayland,
+  microsoft-gsl,
+  libdrm,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "como";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "winft";
+    repo = "como";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-cXCGlrxnJgblDZRfUGIbBHQ1H9L1DYlVypCX7mb76TY=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    python3
+    kdePackages.extra-cmake-modules
+    kdePackages.wrapQtAppsHook
+  ];
+
+  buildInputs = with kdePackages; [
+    # Core
+    kauth
+    kcolorscheme
+    kconfig
+    kcoreaddons
+    kcrash
+    kglobalaccel
+    ki18n
+    kidletime
+    knotifications
+    kpackage
+    ksvg
+    kwidgetsaddons
+    kwindowsystem
+
+    # Config modules
+    kcmutils
+    knewstuff
+    kservice
+    kxmlgui
+
+    # Wayland binary
+    kdbusaddons
+
+    # Optional
+    kdoctools
+
+    kirigami
+    kdecoration
+    kscreenlocker
+    breeze
+
+    qt5compat
+    qtbase
+    qttools
+
+    libepoxy
+    libinput
+    wayland
+    pixman
+    wlroots
+    freetype
+    fontconfig
+    wrapland
+    xwayland
+    # qaccessibilityclient
+    microsoft-gsl
+    libdrm
+  ];
+
+  preConfigure = ''
+    patchShebangs .
+  '';
+
+  # It wants <drm_fourcc.h> and not <libdrm/drm_fourcc.h>
+  env.NIX_CFLAGS_COMPILE = "-isystem ${lib.getDev libdrm}/include/libdrm";
+
+  meta = {
+    description = "Robust and versatile set of libraries to create compositors for the Wayland and X11 windowing systems";
+    homepage = "https://github.com/winft/como";
+    license = with lib.licenses; [ gpl2Only ];
+    maintainers = with lib.maintainers; [ pluiedev ];
+    platforms = lib.platforms.linux;
+  };
+})
