From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klassy: init at 6.4.breeze6.4.0
Date: Mon, 10 Jun 2024 11:40:03 +0000
Message-ID: <318772.patch.1162c28d3eef@nixpkgs.nixlore.dev>
In-Reply-To: <318772@nixpkgs.nixlore.dev>
References: <318772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318772/commits/1162c28d3eefb1c7991186292f7d551cc6c11698
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kl/klassy/package.nix | 75 ++++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/kl/klassy/package.nix

diff --git a/pkgs/by-name/kl/klassy/package.nix b/pkgs/by-name/kl/klassy/package.nix
new file mode 100644
index 000000000000..2cff91c1a4d5
--- /dev/null
+++ b/pkgs/by-name/kl/klassy/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  kdePackages,
+  gitUpdater,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "klassy";
+  version = "6.4.breeze6.4.0";
+
+  src = fetchFromGitHub {
+    owner = "paulmcauley";
+    repo = "klassy";
+    tag = finalAttrs.version;
+    hash = "sha256-+bYS2Upr84BS0IdA0HlCK0FF05yIMVbRvB8jlN5EOUM=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    kdePackages.extra-cmake-modules
+    kdePackages.wrapQtAppsHook
+  ];
+
+  buildInputs = with kdePackages; [
+    qtbase
+    qtdeclarative
+    qttools
+    qtsvg
+
+    frameworkintegration
+    kcmutils
+    kcolorscheme
+    kconfig
+    kcoreaddons
+    kdecoration
+    kguiaddons
+    ki18n
+    kiconthemes
+    kirigami
+    kwidgetsaddons
+    kwindowsystem
+  ];
+
+  # Klassy tries to build for both Qt 5 and 6 at the same time by default
+  # but that is impossible given how Qt setup hooks are currently designed
+  # in Nixpkgs. Given that KDE Plasma 5 has already been removed as of the
+  # time of writing, I figure it's fine to only build the Qt 6 version.
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_QT6" true)
+    (lib.cmakeBool "BUILD_QT5" false)
+  ];
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "Highly customizable binary Window Decoration, Application Style and Global Theme plugin for recent versions of the KDE Plasma desktop";
+    homepage = "https://github.com/paulmcauley/klassy";
+    platforms = lib.platforms.linux;
+    license = with lib.licenses; [
+      bsd3
+      cc0
+      gpl2Only
+      gpl2Plus
+      gpl3Only
+      gpl3Plus # KDE-Accepted-GPL
+      mit
+    ];
+    maintainers = with lib.maintainers; [ pluiedev ];
+    mainProgram = "klassy-settings";
+  };
+})
