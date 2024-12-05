From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haguichi: Migrate to by-pkgs
Date: Thu, 05 Dec 2024 22:38:24 +0000
Message-ID: <362227.patch.e1bf3822864e@nixpkgs.nixlore.dev>
In-Reply-To: <362227@nixpkgs.nixlore.dev>
References: <362227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362227/commits/e1bf3822864e79d1450500aa087588a48ae51aef
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/haguichi/package.nix       | 69 ++++++++++++++++++++++
 pkgs/by-name/ha/haguichi/update.sh         | 13 ++++
 pkgs/tools/networking/haguichi/default.nix | 69 ----------------------
 pkgs/tools/networking/haguichi/update.sh   | 13 ----
 pkgs/top-level/all-packages.nix            |  2 -
 5 files changed, 82 insertions(+), 84 deletions(-)
 create mode 100644 pkgs/by-name/ha/haguichi/package.nix
 create mode 100755 pkgs/by-name/ha/haguichi/update.sh
 delete mode 100644 pkgs/tools/networking/haguichi/default.nix
 delete mode 100755 pkgs/tools/networking/haguichi/update.sh

diff --git a/pkgs/by-name/ha/haguichi/package.nix b/pkgs/by-name/ha/haguichi/package.nix
new file mode 100644
index 000000000000..a0d8c78ba100
--- /dev/null
+++ b/pkgs/by-name/ha/haguichi/package.nix
@@ -0,0 +1,69 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  desktop-file-utils,
+  glib,
+  gtk4,
+  libadwaita,
+  libgee,
+  libportal-gtk4,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  vala,
+  wrapGAppsHook4,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "haguichi";
+  version = "1.5.1";
+
+  src = fetchFromGitHub {
+    owner = "ztefn";
+    repo = "haguichi";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-hSQsKG86QUzv/dfqz2amSXyAaA1ZAk9dTvel9KVgeFs=";
+  };
+
+  postPatch = ''
+    patchShebangs meson_post_install.py
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    python3
+    vala
+    wrapGAppsHook4
+    desktop-file-utils # for update-desktop-database
+    glib # for glib-compile-resources
+    gtk4 # for gtk-update-icon-cache
+  ];
+
+  buildInputs = [
+    glib
+    gtk4
+    libadwaita
+    libgee
+    libportal-gtk4
+  ];
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Graphical frontend for Hamachi on Linux";
+    mainProgram = "haguichi";
+    homepage = "https://haguichi.net/";
+    changelog = "https://haguichi.net/news/release${
+      lib.strings.replaceStrings [ "." ] [ "" ] finalAttrs.version
+    }";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ OPNA2608 ];
+  };
+})
diff --git a/pkgs/by-name/ha/haguichi/update.sh b/pkgs/by-name/ha/haguichi/update.sh
new file mode 100755
index 000000000000..49a76a79d7ae
--- /dev/null
+++ b/pkgs/by-name/ha/haguichi/update.sh
@@ -0,0 +1,13 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq common-updater-scripts
+
+set -euo pipefail
+
+version="$(
+    curl -s https://api.github.com/repos/ztefn/haguichi/releases |
+    jq '.[] | select(.target_commitish!="elementary") | .tag_name' --raw-output |
+    sort --version-sort --reverse |
+    head -n1
+)"
+
+update-source-version haguichi "$version"
diff --git a/pkgs/tools/networking/haguichi/default.nix b/pkgs/tools/networking/haguichi/default.nix
deleted file mode 100644
index a0d8c78ba100..000000000000
--- a/pkgs/tools/networking/haguichi/default.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  desktop-file-utils,
-  glib,
-  gtk4,
-  libadwaita,
-  libgee,
-  libportal-gtk4,
-  meson,
-  ninja,
-  pkg-config,
-  python3,
-  vala,
-  wrapGAppsHook4,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "haguichi";
-  version = "1.5.1";
-
-  src = fetchFromGitHub {
-    owner = "ztefn";
-    repo = "haguichi";
-    rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-hSQsKG86QUzv/dfqz2amSXyAaA1ZAk9dTvel9KVgeFs=";
-  };
-
-  postPatch = ''
-    patchShebangs meson_post_install.py
-  '';
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    python3
-    vala
-    wrapGAppsHook4
-    desktop-file-utils # for update-desktop-database
-    glib # for glib-compile-resources
-    gtk4 # for gtk-update-icon-cache
-  ];
-
-  buildInputs = [
-    glib
-    gtk4
-    libadwaita
-    libgee
-    libportal-gtk4
-  ];
-
-  passthru.updateScript = ./update.sh;
-
-  meta = {
-    description = "Graphical frontend for Hamachi on Linux";
-    mainProgram = "haguichi";
-    homepage = "https://haguichi.net/";
-    changelog = "https://haguichi.net/news/release${
-      lib.strings.replaceStrings [ "." ] [ "" ] finalAttrs.version
-    }";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ OPNA2608 ];
-  };
-})
diff --git a/pkgs/tools/networking/haguichi/update.sh b/pkgs/tools/networking/haguichi/update.sh
deleted file mode 100755
index 49a76a79d7ae..000000000000
--- a/pkgs/tools/networking/haguichi/update.sh
+++ /dev/null
@@ -1,13 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq common-updater-scripts
-
-set -euo pipefail
-
-version="$(
-    curl -s https://api.github.com/repos/ztefn/haguichi/releases |
-    jq '.[] | select(.target_commitish!="elementary") | .tag_name' --raw-output |
-    sort --version-sort --reverse |
-    head -n1
-)"
-
-update-source-version haguichi "$version"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b8ef4e29fec..6d05f99ba2ea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3727,8 +3727,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Cocoa;
   };
 
-  haguichi = callPackage ../tools/networking/haguichi { };
-
   hashcat = callPackage ../tools/security/hashcat {
     inherit (darwin.apple_sdk.frameworks) Foundation IOKit Metal OpenCL;
   };
