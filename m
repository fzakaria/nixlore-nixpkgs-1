From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] theseus-ship: init at 6.2.0
Date: Wed, 06 Nov 2024 12:47:29 +0000
Message-ID: <354009.patch.8ab82672876f@nixpkgs.nixlore.dev>
In-Reply-To: <354009@nixpkgs.nixlore.dev>
References: <354009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354009/commits/8ab82672876f7029ba26a4501dbd9b843e9b0478
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theseus-ship/package.nix | 79 ++++++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/th/theseus-ship/package.nix

diff --git a/pkgs/by-name/th/theseus-ship/package.nix b/pkgs/by-name/th/theseus-ship/package.nix
new file mode 100644
index 000000000000..2965ca7989fc
--- /dev/null
+++ b/pkgs/by-name/th/theseus-ship/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  pkg-config,
+  kdePackages,
+
+  libepoxy,
+  libinput,
+  libcap,
+  como,
+  wrapland,
+  microsoft-gsl,
+  pixman,
+  wayland,
+  wlroots,
+  libdrm,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "theseus-ship";
+  version = "6.2.0";
+
+  src = fetchFromGitHub {
+    owner = "winft";
+    repo = "theseus-ship";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-8KTTkOkYcltcYZ+arvhRQSrHiZDX6F3JwoXVXa8NFKU=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    kdePackages.extra-cmake-modules
+    kdePackages.wrapQtAppsHook
+    libcap
+  ];
+
+  buildInputs = with kdePackages; [
+    kcrash
+    kdbusaddons
+    kwidgetsaddons
+    kirigami
+    kscreenlocker
+    breeze
+    wayland
+    qtbase
+    qttools
+
+    libepoxy
+    libinput
+    como
+    wrapland
+    microsoft-gsl
+    pixman
+    wayland
+    wlroots
+    libdrm
+  ];
+
+  # It wants <drm_fourcc.h> and not <libdrm/drm_fourcc.h>
+  env.NIX_CFLAGS_COMPILE = "-isystem ${lib.getDev libdrm}/include/libdrm";
+
+  cmakeFlags = [
+    # Otherwise the kcoreaddon plugin macro would try to write them to
+    # /plasma (yes, top level). How fun!
+    (lib.cmakeFeature "CMAKE_LIBRARY_OUTPUT_DIRECTORY" "${placeholder "out"}/lib")
+  ];
+
+  meta = {
+    description = "Wayland and X11 Compositor for the KDE Plasma desktop";
+    homepage = "https://github.com/winft/theseus-ship";
+    license = with lib.licenses; [ gpl2Only ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ pluiedev ];
+  };
+})
