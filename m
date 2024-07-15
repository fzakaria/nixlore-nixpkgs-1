From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] budgie-desktop-view: move from budgie scope to top-level
Date: Mon, 15 Jul 2024 15:37:54 +0000
Message-ID: <327402.patch.9bfabc5a06a1@nixpkgs.nixlore.dev>
In-Reply-To: <327402@nixpkgs.nixlore.dev>
References: <327402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327402/commits/9bfabc5a06a13cf02fda8a5b3bddb2aef86e5862
X-GitHub-Login: Montmorency
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/budgie.nix  |  4 +-
 .../bu/budgie-desktop-view/package.nix        | 52 +++++++++++++++++++
 .../budgie/budgie-desktop-view/default.nix    | 52 -------------------
 pkgs/desktops/budgie/default.nix              |  1 -
 4 files changed, 54 insertions(+), 55 deletions(-)
 create mode 100644 pkgs/by-name/bu/budgie-desktop-view/package.nix
 delete mode 100644 pkgs/desktops/budgie/budgie-desktop-view/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/budgie.nix b/nixos/modules/services/x11/desktop-managers/budgie.nix
index 777ae096fc81..64ef6e4f4b30 100644
--- a/nixos/modules/services/x11/desktop-managers/budgie.nix
+++ b/nixos/modules/services/x11/desktop-managers/budgie.nix
@@ -104,7 +104,7 @@ in {
       cursorTheme = mkDefault { name = "Qogir"; package = pkgs.qogir-icon-theme; };
     };
 
-    services.xserver.desktopManager.budgie.sessionPath = [ pkgs.budgie.budgie-desktop-view ];
+    services.xserver.desktopManager.budgie.sessionPath = [ pkgs.budgie-desktop-view ];
 
     environment.extraInit = ''
       ${concatMapStrings (p: ''
@@ -124,7 +124,7 @@ in {
         budgie-backgrounds
         budgie-control-center'
         (budgie-desktop-with-plugins.override { plugins = cfg.extraPlugins; })
-        budgie.budgie-desktop-view
+        budgie-desktop-view
         budgie.budgie-screensaver
         budgie.budgie-session
 
diff --git a/pkgs/by-name/bu/budgie-desktop-view/package.nix b/pkgs/by-name/bu/budgie-desktop-view/package.nix
new file mode 100644
index 000000000000..4c822e94e2f2
--- /dev/null
+++ b/pkgs/by-name/bu/budgie-desktop-view/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  desktop-file-utils,
+  glib,
+  gtk3,
+  intltool,
+  meson,
+  ninja,
+  pkg-config,
+  vala,
+  wrapGAppsHook3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "budgie-desktop-view";
+  version = "1.3";
+
+  src = fetchFromGitHub {
+    owner = "BuddiesOfBudgie";
+    repo = "budgie-desktop-view";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-k6VfAGWvUarhBFnREasOvWH3M9uuT5SFUpMFmKo1fmE=";
+  };
+
+  nativeBuildInputs = [
+    desktop-file-utils
+    intltool
+    meson
+    ninja
+    pkg-config
+    vala
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+  ];
+
+  mesonFlags = [ (lib.mesonBool "werror" false) ];
+
+  meta = {
+    description = "Official Budgie desktop icons application/implementation";
+    homepage = "https://github.com/BuddiesOfBudgie/budgie-desktop-view";
+    mainProgram = "org.buddiesofbudgie.budgie-desktop-view";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = lib.teams.budgie.members;
+  };
+})
diff --git a/pkgs/desktops/budgie/budgie-desktop-view/default.nix b/pkgs/desktops/budgie/budgie-desktop-view/default.nix
deleted file mode 100644
index 4c822e94e2f2..000000000000
--- a/pkgs/desktops/budgie/budgie-desktop-view/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  desktop-file-utils,
-  glib,
-  gtk3,
-  intltool,
-  meson,
-  ninja,
-  pkg-config,
-  vala,
-  wrapGAppsHook3,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "budgie-desktop-view";
-  version = "1.3";
-
-  src = fetchFromGitHub {
-    owner = "BuddiesOfBudgie";
-    repo = "budgie-desktop-view";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-k6VfAGWvUarhBFnREasOvWH3M9uuT5SFUpMFmKo1fmE=";
-  };
-
-  nativeBuildInputs = [
-    desktop-file-utils
-    intltool
-    meson
-    ninja
-    pkg-config
-    vala
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    glib
-    gtk3
-  ];
-
-  mesonFlags = [ (lib.mesonBool "werror" false) ];
-
-  meta = {
-    description = "Official Budgie desktop icons application/implementation";
-    homepage = "https://github.com/BuddiesOfBudgie/budgie-desktop-view";
-    mainProgram = "org.buddiesofbudgie.budgie-desktop-view";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.linux;
-    maintainers = lib.teams.budgie.members;
-  };
-})
diff --git a/pkgs/desktops/budgie/default.nix b/pkgs/desktops/budgie/default.nix
index 033db368e653..3561dce0b61e 100644
--- a/pkgs/desktops/budgie/default.nix
+++ b/pkgs/desktops/budgie/default.nix
@@ -6,7 +6,6 @@ lib.makeScope newScope (
     inherit (self) callPackage;
   in
   {
-    budgie-desktop-view = callPackage ./budgie-desktop-view { };
     budgie-gsettings-overrides = callPackage ./budgie-gsettings-overrides { };
     budgie-screensaver = callPackage ./budgie-screensaver { };
     budgie-session = callPackage ./budgie-session { };
