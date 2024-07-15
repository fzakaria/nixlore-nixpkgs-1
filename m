From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] budgie-analogue-clock-applet: move from budgiePlugins scope to top-level
Date: Mon, 15 Jul 2024 15:38:09 +0000
Message-ID: <327402.patch.731fb7477cff@nixpkgs.nixlore.dev>
In-Reply-To: <327402@nixpkgs.nixlore.dev>
References: <327402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327402/commits/731fb7477cffb5578f674d1bec0f6dafc6e3416b
X-GitHub-Login: Montmorency
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/budgie.nix  |  2 +-
 nixos/tests/budgie.nix                        |  2 +-
 .../budgie-analogue-clock-applet/package.nix  | 45 +++++++++++++++++++
 .../budgie-analogue-clock-applet/default.nix  | 45 -------------------
 pkgs/desktops/budgie/plugins/default.nix      |  1 -
 5 files changed, 47 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/bu/budgie-analogue-clock-applet/package.nix
 delete mode 100644 pkgs/desktops/budgie/plugins/budgie-analogue-clock-applet/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/budgie.nix b/nixos/modules/services/x11/desktop-managers/budgie.nix
index 64df1804680e..e94a9e015935 100644
--- a/nixos/modules/services/x11/desktop-managers/budgie.nix
+++ b/nixos/modules/services/x11/desktop-managers/budgie.nix
@@ -80,7 +80,7 @@ in {
         description = "Extra plugins for the Budgie desktop";
         type = types.listOf types.package;
         default = [];
-        example = literalExpression "[ pkgs.budgiePlugins.budgie-analogue-clock-applet ]";
+        example = literalExpression "[ pkgs.budgie-analogue-clock-applet ]";
       };
     };
 
diff --git a/nixos/tests/budgie.nix b/nixos/tests/budgie.nix
index f9d873af95e3..9f24ea71de1d 100644
--- a/nixos/tests/budgie.nix
+++ b/nixos/tests/budgie.nix
@@ -25,7 +25,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     services.xserver.desktopManager.budgie = {
       enable = true;
       extraPlugins = [
-        pkgs.budgiePlugins.budgie-analogue-clock-applet
+        pkgs.budgie-analogue-clock-applet
       ];
     };
   };
diff --git a/pkgs/by-name/bu/budgie-analogue-clock-applet/package.nix b/pkgs/by-name/bu/budgie-analogue-clock-applet/package.nix
new file mode 100644
index 000000000000..873ee28d4e86
--- /dev/null
+++ b/pkgs/by-name/bu/budgie-analogue-clock-applet/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  vala,
+  budgie-desktop,
+  gtk3,
+  libpeas,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "budgie-analogue-clock-applet";
+  version = "2.0";
+
+  src = fetchFromGitHub {
+    owner = "samlane-ma";
+    repo = "analogue-clock-applet";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-yId5bbdmELinBmZ5eISa5hQSYkeZCkix2FJ287GdcCs=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    vala
+  ];
+
+  buildInputs = [
+    budgie-desktop
+    gtk3
+    libpeas
+  ];
+
+  meta = {
+    description = "Analogue Clock Applet for the Budgie desktop";
+    homepage = "https://github.com/samlane-ma/analogue-clock-applet";
+    license = lib.licenses.gpl3Plus;
+    maintainers = lib.teams.budgie.members;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/budgie/plugins/budgie-analogue-clock-applet/default.nix b/pkgs/desktops/budgie/plugins/budgie-analogue-clock-applet/default.nix
deleted file mode 100644
index 873ee28d4e86..000000000000
--- a/pkgs/desktops/budgie/plugins/budgie-analogue-clock-applet/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  pkg-config,
-  vala,
-  budgie-desktop,
-  gtk3,
-  libpeas,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "budgie-analogue-clock-applet";
-  version = "2.0";
-
-  src = fetchFromGitHub {
-    owner = "samlane-ma";
-    repo = "analogue-clock-applet";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-yId5bbdmELinBmZ5eISa5hQSYkeZCkix2FJ287GdcCs=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    vala
-  ];
-
-  buildInputs = [
-    budgie-desktop
-    gtk3
-    libpeas
-  ];
-
-  meta = {
-    description = "Analogue Clock Applet for the Budgie desktop";
-    homepage = "https://github.com/samlane-ma/analogue-clock-applet";
-    license = lib.licenses.gpl3Plus;
-    maintainers = lib.teams.budgie.members;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/desktops/budgie/plugins/default.nix b/pkgs/desktops/budgie/plugins/default.nix
index ad9da6bb4b85..885e7c01bb67 100644
--- a/pkgs/desktops/budgie/plugins/default.nix
+++ b/pkgs/desktops/budgie/plugins/default.nix
@@ -1,6 +1,5 @@
 { callPackage }:
 {
-  budgie-analogue-clock-applet = callPackage ./budgie-analogue-clock-applet { };
   budgie-media-player-applet = callPackage ./budgie-media-player-applet { };
   budgie-user-indicator-redux = callPackage ./budgie-user-indicator-redux { };
 }
