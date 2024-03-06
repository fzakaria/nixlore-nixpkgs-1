From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "kde/plasma: apply hacks to fix build"
Date: Wed, 06 Mar 2024 10:05:22 +0000
Message-ID: <293717.patch.516bd5c9279f@nixpkgs.nixlore.dev>
In-Reply-To: <293717@nixpkgs.nixlore.dev>
References: <293717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293717/commits/516bd5c9279f4be737567348eb5486f577656ea9
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 35f59cc7a5022d33fc23e14ca29ae9684db8ee3e.
---
 pkgs/kde/plasma/breeze-gtk/default.nix      | 5 -----
 pkgs/kde/plasma/breeze-plymouth/default.nix | 3 ---
 pkgs/kde/plasma/kpipewire/default.nix       | 9 ---------
 3 files changed, 17 deletions(-)

diff --git a/pkgs/kde/plasma/breeze-gtk/default.nix b/pkgs/kde/plasma/breeze-gtk/default.nix
index 621ae4f88aae..fc0bc4759d48 100644
--- a/pkgs/kde/plasma/breeze-gtk/default.nix
+++ b/pkgs/kde/plasma/breeze-gtk/default.nix
@@ -10,10 +10,5 @@ mkKdeDerivation {
   # FIXME(later): upstream
   patches = [./0001-fix-add-executable-bit.patch];
 
-  # FIXME: hack to fix build, remove for 6.0.2
-  postPatch = ''
-    substituteInPlace CMakeLists.txt --replace-fail "ECM 6.0.1" "ECM 6.0.0"
-  '';
-
   extraNativeBuildInputs = [sass python3 python3Packages.pycairo];
 }
diff --git a/pkgs/kde/plasma/breeze-plymouth/default.nix b/pkgs/kde/plasma/breeze-plymouth/default.nix
index b69ff3601a56..7551eca94e3a 100644
--- a/pkgs/kde/plasma/breeze-plymouth/default.nix
+++ b/pkgs/kde/plasma/breeze-plymouth/default.nix
@@ -41,9 +41,6 @@ in
       postPatch =
         ''
           substituteInPlace cmake/FindPlymouth.cmake --subst-var out
-
-          # FIXME: hack to fix build, remove for 6.0.2
-          substituteInPlace CMakeLists.txt --replace-fail "ECM 6.0.1" "ECM 6.0.0"
         ''
         + lib.optionalString (logoFile != null) ''
           cp ${logoFile} breeze/images/${resolvedLogoName}.logo.png
diff --git a/pkgs/kde/plasma/kpipewire/default.nix b/pkgs/kde/plasma/kpipewire/default.nix
index 18e595f39e16..c79bfc792d51 100644
--- a/pkgs/kde/plasma/kpipewire/default.nix
+++ b/pkgs/kde/plasma/kpipewire/default.nix
@@ -1,6 +1,5 @@
 {
   mkKdeDerivation,
-  fetchpatch,
   qtquick3d,
   pkg-config,
   pipewire,
@@ -11,14 +10,6 @@
 mkKdeDerivation {
   pname = "kpipewire";
 
-  # FIXME: backport to fix build, remove for 6.0.2
-  patches = [
-    (fetchpatch {
-      url = "https://invent.kde.org/plasma/kpipewire/-/commit/df052bfa3c66d24109f40f18266ee057d1838b9b.patch";
-      hash = "sha256-69ftUUz5cvG/CmCw3hHFeU8XKhZPJjnx1raJCCay38g=";
-    })
-  ];
-
   extraNativeBuildInputs = [pkg-config];
   extraBuildInputs = [qtquick3d pipewire ffmpeg mesa libva];
 }
