From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] calaos_installer: move to by-name
Date: Fri, 18 Apr 2025 21:30:51 +0000
Message-ID: <399863.patch.c6f88a97d5ec@nixpkgs.nixlore.dev>
In-Reply-To: <399863@nixpkgs.nixlore.dev>
References: <399863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399863/commits/c6f88a97d5ec80e907c339ee755fb6a743dbaa01
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calaos_installer/package.nix | 49 ++++++++++++++++++++
 pkgs/misc/calaos/installer/default.nix       | 49 --------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 49 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/by-name/ca/calaos_installer/package.nix
 delete mode 100644 pkgs/misc/calaos/installer/default.nix

diff --git a/pkgs/by-name/ca/calaos_installer/package.nix b/pkgs/by-name/ca/calaos_installer/package.nix
new file mode 100644
index 000000000000..1af9b86e5178
--- /dev/null
+++ b/pkgs/by-name/ca/calaos_installer/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "calaos_installer";
+  version = "3.11";
+
+  src = fetchFromGitHub {
+    owner = "calaos";
+    repo = "calaos_installer";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-e/f58VtGmKukdv4rIrGljXhA9d/xUycM5V6I1FT5qeY=";
+  };
+
+  buildInputs = [ libsForQt5.qtbase ];
+  nativeBuildInputs = with libsForQt5; [
+    qmake
+    wrapQtAppsHook
+    qttools
+  ];
+
+  qmakeFlags = [ "REVISION=${finalAttrs.version}" ];
+
+  installPhase =
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        mkdir -p $out/Applications
+        cp -a calaos_installer.app $out/Applications
+      ''
+    else
+      ''
+        mkdir -p $out/bin
+        cp -a calaos_installer $out/bin
+      '';
+
+  meta = {
+    description = "Calaos Installer, a tool to create calaos configuration";
+    mainProgram = "calaos_installer";
+    homepage = "https://www.calaos.fr/";
+    downloadPage = "https://github.com/calaos/calaos_installer/";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ tiramiseb ];
+  };
+})
diff --git a/pkgs/misc/calaos/installer/default.nix b/pkgs/misc/calaos/installer/default.nix
deleted file mode 100644
index 1af9b86e5178..000000000000
--- a/pkgs/misc/calaos/installer/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  libsForQt5,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "calaos_installer";
-  version = "3.11";
-
-  src = fetchFromGitHub {
-    owner = "calaos";
-    repo = "calaos_installer";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-e/f58VtGmKukdv4rIrGljXhA9d/xUycM5V6I1FT5qeY=";
-  };
-
-  buildInputs = [ libsForQt5.qtbase ];
-  nativeBuildInputs = with libsForQt5; [
-    qmake
-    wrapQtAppsHook
-    qttools
-  ];
-
-  qmakeFlags = [ "REVISION=${finalAttrs.version}" ];
-
-  installPhase =
-    if stdenv.hostPlatform.isDarwin then
-      ''
-        mkdir -p $out/Applications
-        cp -a calaos_installer.app $out/Applications
-      ''
-    else
-      ''
-        mkdir -p $out/bin
-        cp -a calaos_installer $out/bin
-      '';
-
-  meta = {
-    description = "Calaos Installer, a tool to create calaos configuration";
-    mainProgram = "calaos_installer";
-    homepage = "https://www.calaos.fr/";
-    downloadPage = "https://github.com/calaos/calaos_installer/";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ tiramiseb ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26401dd6cc34..6b8af98137c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18330,8 +18330,6 @@ with pkgs;
 
   brgenml1lpr = pkgsi686Linux.callPackage ../misc/cups/drivers/brgenml1lpr { };
 
-  calaos_installer = callPackage ../misc/calaos/installer { };
-
   clinfo = callPackage ../tools/system/clinfo {
     inherit (darwin.apple_sdk.frameworks) OpenCL;
   };
