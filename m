From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] budgie-user-indicator-redux: move from budgiePlugins scope to top-level
Date: Mon, 15 Jul 2024 15:38:13 +0000
Message-ID: <327402.patch.6a8e6c209fcf@nixpkgs.nixlore.dev>
In-Reply-To: <327402@nixpkgs.nixlore.dev>
References: <327402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327402/commits/6a8e6c209fcf02a02e52d478aec036d590d0428e
X-GitHub-Login: Montmorency
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../budgie-user-indicator-redux/package.nix   | 54 +++++++++++++++++++
 .../budgie-user-indicator-redux/default.nix   | 54 -------------------
 pkgs/desktops/budgie/plugins/default.nix      |  1 -
 3 files changed, 54 insertions(+), 55 deletions(-)
 create mode 100644 pkgs/by-name/bu/budgie-user-indicator-redux/package.nix
 delete mode 100644 pkgs/desktops/budgie/plugins/budgie-user-indicator-redux/default.nix

diff --git a/pkgs/by-name/bu/budgie-user-indicator-redux/package.nix b/pkgs/by-name/bu/budgie-user-indicator-redux/package.nix
new file mode 100644
index 000000000000..ddd0f45a34b5
--- /dev/null
+++ b/pkgs/by-name/bu/budgie-user-indicator-redux/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  accountsservice,
+  budgie-desktop,
+  gtk3,
+  intltool,
+  libgee,
+  libpeas,
+  meson,
+  ninja,
+  pkg-config,
+  sassc,
+  vala,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "budgie-user-indicator-redux";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "EbonJaeger";
+    repo = "budgie-user-indicator-redux";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-X9b4H4PnrYGb/T7Sg9iXQeNDLoO1l0VCdbOCGUAgwC4=";
+  };
+
+  nativeBuildInputs = [
+    intltool
+    meson
+    ninja
+    pkg-config
+    vala
+  ];
+
+  buildInputs = [
+    accountsservice
+    budgie-desktop
+    gtk3
+    libgee
+    libpeas
+    sassc
+  ];
+
+  meta = {
+    description = "Manage your user session from the Budgie panel";
+    homepage = "https://github.com/EbonJaeger/budgie-user-indicator-redux";
+    changelog = "https://github.com/EbonJaeger/budgie-user-indicator-redux/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = lib.teams.budgie.members;
+  };
+})
diff --git a/pkgs/desktops/budgie/plugins/budgie-user-indicator-redux/default.nix b/pkgs/desktops/budgie/plugins/budgie-user-indicator-redux/default.nix
deleted file mode 100644
index ddd0f45a34b5..000000000000
--- a/pkgs/desktops/budgie/plugins/budgie-user-indicator-redux/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  accountsservice,
-  budgie-desktop,
-  gtk3,
-  intltool,
-  libgee,
-  libpeas,
-  meson,
-  ninja,
-  pkg-config,
-  sassc,
-  vala,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "budgie-user-indicator-redux";
-  version = "1.0.2";
-
-  src = fetchFromGitHub {
-    owner = "EbonJaeger";
-    repo = "budgie-user-indicator-redux";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-X9b4H4PnrYGb/T7Sg9iXQeNDLoO1l0VCdbOCGUAgwC4=";
-  };
-
-  nativeBuildInputs = [
-    intltool
-    meson
-    ninja
-    pkg-config
-    vala
-  ];
-
-  buildInputs = [
-    accountsservice
-    budgie-desktop
-    gtk3
-    libgee
-    libpeas
-    sassc
-  ];
-
-  meta = {
-    description = "Manage your user session from the Budgie panel";
-    homepage = "https://github.com/EbonJaeger/budgie-user-indicator-redux";
-    changelog = "https://github.com/EbonJaeger/budgie-user-indicator-redux/blob/${finalAttrs.src.rev}/CHANGELOG.md";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    maintainers = lib.teams.budgie.members;
-  };
-})
diff --git a/pkgs/desktops/budgie/plugins/default.nix b/pkgs/desktops/budgie/plugins/default.nix
index 66d60303d55a..b9e7043e3883 100644
--- a/pkgs/desktops/budgie/plugins/default.nix
+++ b/pkgs/desktops/budgie/plugins/default.nix
@@ -1,4 +1,3 @@
 { callPackage }:
 {
-  budgie-user-indicator-redux = callPackage ./budgie-user-indicator-redux { };
 }
