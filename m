From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] print-manager removed in 24.02
Date: Sun, 22 Dec 2024 16:28:14 +0000
Message-ID: <367400.patch.67b9819d4e3b@nixpkgs.nixlore.dev>
In-Reply-To: <367400@nixpkgs.nixlore.dev>
References: <367400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367400/commits/67b9819d4e3b1724d92cf97bc54d4c34a836751f
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://community.kde.org/KDE_Gear/24.02_Release_notes
---
 pkgs/applications/kde/default.nix       |  1 -
 pkgs/applications/kde/print-manager.nix | 53 -------------------------
 2 files changed, 54 deletions(-)
 delete mode 100644 pkgs/applications/kde/print-manager.nix

diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
index ec7a638ead54..49660b67e6f0 100644
--- a/pkgs/applications/kde/default.nix
+++ b/pkgs/applications/kde/default.nix
@@ -233,7 +233,6 @@ let
       pim-data-exporter = callPackage ./pim-data-exporter.nix {};
       pim-sieve-editor = callPackage ./pim-sieve-editor.nix {};
       pimcommon = callPackage ./pimcommon.nix {};
-      print-manager = callPackage ./print-manager.nix {};
       rocs = callPackage ./rocs.nix {};
       skanlite = callPackage ./skanlite.nix {};
       skanpage = callPackage ./skanpage.nix {};
diff --git a/pkgs/applications/kde/print-manager.nix b/pkgs/applications/kde/print-manager.nix
deleted file mode 100644
index 5b213cc914ee..000000000000
--- a/pkgs/applications/kde/print-manager.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  mkDerivation,
-  lib,
-  extra-cmake-modules,
-  cups,
-  ki18n,
-  kconfig,
-  kconfigwidgets,
-  kdbusaddons,
-  kiconthemes,
-  kcmutils,
-  kio,
-  knotifications,
-  kwidgetsaddons,
-  kwindowsystem,
-  kitemviews,
-  plasma-framework,
-  qtdeclarative,
-}:
-
-mkDerivation {
-  pname = "print-manager";
-  meta = {
-    license = [ lib.licenses.gpl2 ];
-    maintainers = [ lib.maintainers.ttuegel ];
-  };
-  nativeBuildInputs = [ extra-cmake-modules ];
-  buildInputs = [
-    cups
-    ki18n
-  ];
-  propagatedBuildInputs = [
-    kconfig
-    kconfigwidgets
-    kdbusaddons
-    kiconthemes
-    kcmutils
-    knotifications
-    kwidgetsaddons
-    kitemviews
-    kio
-    kwindowsystem
-    plasma-framework
-    qtdeclarative
-  ];
-  outputs = [
-    "out"
-    "dev"
-  ];
-  # Fix build with cups deprecations etc.
-  # See: https://github.com/NixOS/nixpkgs/issues/73334
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations -Wno-error=format-security";
-}
