From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/31] waylock: migrate to by-name
Date: Sat, 27 Apr 2024 17:23:11 +0000
Message-ID: <307268.patch.e4deb700469e@nixpkgs.nixlore.dev>
In-Reply-To: <307268@nixpkgs.nixlore.dev>
References: <307268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307268/commits/e4deb700469e5f1b8c4d9a85afe20dbf596d3996
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/waylock/default.nix | 52 ----------------------
 pkgs/applications/misc/waylock/update.nu   |  5 ---
 pkgs/by-name/wa/waylock/package.nix        | 52 ++++++++++++++++++++++
 pkgs/by-name/wa/waylock/update.nu          |  5 +++
 pkgs/top-level/all-packages.nix            |  2 +-
 5 files changed, 58 insertions(+), 58 deletions(-)
 delete mode 100644 pkgs/applications/misc/waylock/default.nix
 delete mode 100755 pkgs/applications/misc/waylock/update.nu
 create mode 100644 pkgs/by-name/wa/waylock/package.nix
 create mode 100755 pkgs/by-name/wa/waylock/update.nu

diff --git a/pkgs/applications/misc/waylock/default.nix b/pkgs/applications/misc/waylock/default.nix
deleted file mode 100644
index 7ca34c07f8cd..000000000000
--- a/pkgs/applications/misc/waylock/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitea
-, libxkbcommon
-, pam
-, pkg-config
-, scdoc
-, wayland
-, wayland-protocols
-, zig
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "waylock";
-  version = "1.0.0";
-
-  src = fetchFromGitea {
-    domain = "codeberg.org";
-    owner = "ifreund";
-    repo = "waylock";
-    rev = "v${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-Z5YNaR+jocJ4hS7NT8oAlrMnqNfD8KRzOyyqdVGDSl0=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    scdoc
-    wayland
-    zig.hook
-  ];
-
-  buildInputs = [
-    wayland-protocols
-    libxkbcommon
-    pam
-  ];
-
-  zigBuildFlags = [ "-Dman-pages" ];
-
-  passthru.updateScript = ./update.nu;
-
-  meta = {
-    homepage = "https://codeberg.org/ifreund/waylock";
-    changelog = "https://codeberg.org/ifreund/waylock/releases/tag/v${finalAttrs.version}";
-    description = "A small screenlocker for Wayland compositors";
-    license = lib.licenses.isc;
-    maintainers = with lib.maintainers; [ adamcstephens jordanisaacs ];
-    mainProgram = "waylock";
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/applications/misc/waylock/update.nu b/pkgs/applications/misc/waylock/update.nu
deleted file mode 100755
index 514a755db1a3..000000000000
--- a/pkgs/applications/misc/waylock/update.nu
+++ /dev/null
@@ -1,5 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i nu -p nushell common-updater-scripts
-
-let latest_tag = list-git-tags --url=https://codeberg.org/ifreund/waylock | lines | sort --natural | str replace v '' | last
-update-source-version waylock $latest_tag
diff --git a/pkgs/by-name/wa/waylock/package.nix b/pkgs/by-name/wa/waylock/package.nix
new file mode 100644
index 000000000000..7ca34c07f8cd
--- /dev/null
+++ b/pkgs/by-name/wa/waylock/package.nix
@@ -0,0 +1,52 @@
+{ lib
+, stdenv
+, fetchFromGitea
+, libxkbcommon
+, pam
+, pkg-config
+, scdoc
+, wayland
+, wayland-protocols
+, zig
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "waylock";
+  version = "1.0.0";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "ifreund";
+    repo = "waylock";
+    rev = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-Z5YNaR+jocJ4hS7NT8oAlrMnqNfD8KRzOyyqdVGDSl0=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    scdoc
+    wayland
+    zig.hook
+  ];
+
+  buildInputs = [
+    wayland-protocols
+    libxkbcommon
+    pam
+  ];
+
+  zigBuildFlags = [ "-Dman-pages" ];
+
+  passthru.updateScript = ./update.nu;
+
+  meta = {
+    homepage = "https://codeberg.org/ifreund/waylock";
+    changelog = "https://codeberg.org/ifreund/waylock/releases/tag/v${finalAttrs.version}";
+    description = "A small screenlocker for Wayland compositors";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ adamcstephens jordanisaacs ];
+    mainProgram = "waylock";
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/wa/waylock/update.nu b/pkgs/by-name/wa/waylock/update.nu
new file mode 100755
index 000000000000..514a755db1a3
--- /dev/null
+++ b/pkgs/by-name/wa/waylock/update.nu
@@ -0,0 +1,5 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i nu -p nushell common-updater-scripts
+
+let latest_tag = list-git-tags --url=https://codeberg.org/ifreund/waylock | lines | sort --natural | str replace v '' | last
+update-source-version waylock $latest_tag
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e4edfde1a894..ec346d67d5aa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31810,7 +31810,7 @@ with pkgs;
 
   waycorner = callPackage ../applications/misc/waycorner { };
 
-  waylock = callPackage ../applications/misc/waylock {
+  waylock = callPackage ../by-name/wa/waylock/package.nix {
     zig = zig_0_11;
   };
 
