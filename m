From: =?utf-8?q?Fausto_N=C3=BA=C3=B1ez_Alberro?= <fausto.nunez@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kdeApplications.koi: init at 0.3.1
Date: Sat, 21 Sep 2024 09:02:52 +0000
Message-ID: <343462.patch.ca3c9deb90fd@nixpkgs.nixlore.dev>
In-Reply-To: <343462@nixpkgs.nixlore.dev>
References: <343462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343462/commits/ca3c9deb90fd83a44d013b92c34e78c2383b4a2b
X-GitHub-Login: fnune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Koi](https://github.com/baduhai/Koi) is a scheduling theme switcher for
KDE that I have been using on Plasma 6 for the last few days. It has
been working great for me, and I was originally looking for it within
`nixpkgs`, but couldn't find it, so here it is.

This is the derivation I have been testing it with:
https://github.com/fnune/home.nix/commit/7edb3f60a8ee767268ac2a9915f8720d745802f0

I have also been running it from my own development fork of `nixpkgs`
using the same code I'm submitting here.
---
 pkgs/kde/default.nix                 |  1 +
 pkgs/kde/third-party/koi/default.nix | 55 ++++++++++++++++++++++++++++
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/kde/third-party/koi/default.nix

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index 7d855dae05eb..ee011c3a7ae8 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -88,6 +88,7 @@ let
 
         applet-window-buttons6 = self.callPackage ./third-party/applet-window-buttons6 { };
         karousel = self.callPackage ./third-party/karousel { };
+        koi = self.callPackage ./third-party/koi { };
         krohnkite = self.callPackage ./third-party/krohnkite { };
         kzones = self.callPackage ./third-party/kzones { };
       }
diff --git a/pkgs/kde/third-party/koi/default.nix b/pkgs/kde/third-party/koi/default.nix
new file mode 100644
index 000000000000..dab4e10564d4
--- /dev/null
+++ b/pkgs/kde/third-party/koi/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  kconfig,
+  kcoreaddons,
+  kwidgetsaddons,
+  wrapQtAppsHook,
+}:
+stdenv.mkDerivation rec {
+  pname = "koi";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "baduhai";
+    repo = "Koi";
+    rev = version;
+    sha256 = "sha256-dhpuKIY/Xi62hzJlnVCIOF0k6uoQ3zH129fLq/r+Kmg";
+  };
+
+  # See https://github.com/baduhai/Koi/blob/master/development/Nix%20OS/dev.nix
+  sourceRoot = "source/src";
+  nativeBuildInputs = [
+    cmake
+    wrapQtAppsHook
+  ];
+  buildInputs = [
+    kconfig
+    kcoreaddons
+    kwidgetsaddons
+  ];
+
+  meta = with lib; {
+    description = "Scheduling LIGHT/DARK Theme Converter for the KDE Plasma Desktop";
+    longDescription = ''
+      Koi is a program designed to provide the KDE Plasma Desktop functionality to automatically switch between light and dark themes. Koi is under semi-active development, and while it is stable enough to use daily, expect bugs. Koi is designed to be used with Plasma, and while some features may function under different desktop environments, they are unlikely to work and untested.
+
+      Features:
+
+      - Toggle between light and dark presets based on time
+      - Change Plasma style
+      - Change Qt colour scheme
+      - Change Icon theme
+      - Change GTK theme
+      - Change wallpaper
+      - Hide application to system tray
+      - Toggle between LIGHT/DARK themes by clicking mouse wheel
+    '';
+    license = licenses.lgpl3;
+    platforms = platforms.linux;
+    homepage = "https://github.com/baduhai/Koi";
+    maintainers = [ ];
+  };
+}
