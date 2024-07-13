From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/37] budgie-backgrounds: move from budgie scope to top-level
Date: Sat, 13 Jul 2024 01:08:24 +0000
Message-ID: <326687.patch.ba97c97f321f@nixpkgs.nixlore.dev>
In-Reply-To: <326687@nixpkgs.nixlore.dev>
References: <326687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326687/commits/ba97c97f321f0f7f0ea8d51f180dd6d1bd026309
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/budgie.nix  |  2 +-
 .../by-name/bu/budgie-backgrounds/package.nix | 36 +++++++++++++++++++
 .../budgie/budgie-backgrounds/default.nix     | 36 -------------------
 pkgs/desktops/budgie/default.nix              |  1 -
 4 files changed, 37 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/by-name/bu/budgie-backgrounds/package.nix
 delete mode 100644 pkgs/desktops/budgie/budgie-backgrounds/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/budgie.nix b/nixos/modules/services/x11/desktop-managers/budgie.nix
index 7f43a939970b..79df6b044a6a 100644
--- a/nixos/modules/services/x11/desktop-managers/budgie.nix
+++ b/nixos/modules/services/x11/desktop-managers/budgie.nix
@@ -121,7 +121,7 @@ in {
     environment.systemPackages = with pkgs;
       [
         # Budgie Desktop.
-        budgie.budgie-backgrounds
+        budgie-backgrounds
         budgie-control-center
         (budgie.budgie-desktop-with-plugins.override { plugins = cfg.extraPlugins; })
         budgie.budgie-desktop-view
diff --git a/pkgs/by-name/bu/budgie-backgrounds/package.nix b/pkgs/by-name/bu/budgie-backgrounds/package.nix
new file mode 100644
index 000000000000..3421da2e1212
--- /dev/null
+++ b/pkgs/by-name/bu/budgie-backgrounds/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  imagemagick,
+  jhead,
+  meson,
+  ninja,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "budgie-backgrounds";
+  version = "3.0";
+
+  src = fetchFromGitHub {
+    owner = "BuddiesOfBudgie";
+    repo = "budgie-backgrounds";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-2E6+WDLIAwqiiPMJw+tLDCT3CnpboH4X0cB87zw/hBQ=";
+  };
+
+  nativeBuildInputs = [
+    imagemagick
+    jhead
+    meson
+    ninja
+  ];
+
+  meta = {
+    description = "Default background set for the Budgie Desktop";
+    homepage = "https://github.com/BuddiesOfBudgie/budgie-backgrounds";
+    platforms = lib.platforms.linux;
+    maintainers = lib.teams.budgie.members;
+    license = lib.licenses.cc0;
+  };
+})
diff --git a/pkgs/desktops/budgie/budgie-backgrounds/default.nix b/pkgs/desktops/budgie/budgie-backgrounds/default.nix
deleted file mode 100644
index 3421da2e1212..000000000000
--- a/pkgs/desktops/budgie/budgie-backgrounds/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  imagemagick,
-  jhead,
-  meson,
-  ninja,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "budgie-backgrounds";
-  version = "3.0";
-
-  src = fetchFromGitHub {
-    owner = "BuddiesOfBudgie";
-    repo = "budgie-backgrounds";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-2E6+WDLIAwqiiPMJw+tLDCT3CnpboH4X0cB87zw/hBQ=";
-  };
-
-  nativeBuildInputs = [
-    imagemagick
-    jhead
-    meson
-    ninja
-  ];
-
-  meta = {
-    description = "Default background set for the Budgie Desktop";
-    homepage = "https://github.com/BuddiesOfBudgie/budgie-backgrounds";
-    platforms = lib.platforms.linux;
-    maintainers = lib.teams.budgie.members;
-    license = lib.licenses.cc0;
-  };
-})
diff --git a/pkgs/desktops/budgie/default.nix b/pkgs/desktops/budgie/default.nix
index ad3879038e4c..729051251727 100644
--- a/pkgs/desktops/budgie/default.nix
+++ b/pkgs/desktops/budgie/default.nix
@@ -6,7 +6,6 @@ lib.makeScope newScope (
     inherit (self) callPackage;
   in
   {
-    budgie-backgrounds = callPackage ./budgie-backgrounds { };
     budgie-control-center = callPackage ./budgie-control-center { };
     budgie-desktop = callPackage ./budgie-desktop { };
     budgie-desktop-view = callPackage ./budgie-desktop-view { };
