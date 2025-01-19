From: "hexclover" <47456195+hexclover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kdocker: move to by-name/kd
Date: Sun, 19 Jan 2025 08:26:42 +0000
Message-ID: <374973.patch.6ade29b7831d@nixpkgs.nixlore.dev>
In-Reply-To: <374973@nixpkgs.nixlore.dev>
References: <374973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374973/commits/6ade29b7831d5a0aaefc2053ea978c35ac000a26
X-GitHub-Login: hexclover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kd/kdocker/package.nix | 57 +++++++++++++++++++++++++++++
 pkgs/tools/X11/kdocker/default.nix  | 57 -----------------------------
 pkgs/top-level/all-packages.nix     |  2 -
 3 files changed, 57 insertions(+), 59 deletions(-)
 create mode 100644 pkgs/by-name/kd/kdocker/package.nix
 delete mode 100644 pkgs/tools/X11/kdocker/default.nix

diff --git a/pkgs/by-name/kd/kdocker/package.nix b/pkgs/by-name/kd/kdocker/package.nix
new file mode 100644
index 000000000000..01c3b246f91f
--- /dev/null
+++ b/pkgs/by-name/kd/kdocker/package.nix
@@ -0,0 +1,57 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  qmake,
+  wrapQtAppsHook,
+  libX11,
+  libXmu,
+  libXpm,
+  qtbase,
+  qtx11extras,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kdocker";
+  version = "5.4";
+
+  src = fetchFromGitHub {
+    owner = "user-none";
+    repo = "KDocker";
+    rev = "${finalAttrs.version}";
+    hash = "sha256-CTz2M9nv5Rf1amnSpLiIUZLH9Q3te6ZyFNUzSGHdYJc=";
+  };
+
+  nativeBuildInputs = [
+    qmake
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libX11
+    libXmu
+    libXpm
+    qtbase
+    qtx11extras
+  ];
+
+  prePatch = ''
+    for h in Xatom Xlib Xmu; do
+      sed -i "s|#include <$h|#include <X11/$h|" src/xlibutil.h src/{kdocker,scanner,trayitem,trayitemmanager}.cpp
+    done
+    for t in target icons desktop appdata; do
+      sed -i "s|$t.path = /usr|$t.path = $out|" kdocker.pro
+    done
+    sed -i "s|/etc/bash_completion.d|$out/share/bash-completion/completions|" kdocker.pro
+  '';
+
+  meta = with lib; {
+    description = "Dock any application into the system tray";
+    homepage = "https://github.com/user-none/KDocker";
+    changelog = "https://github.com/user-none/KDocker/blob/${finalAttrs.version}/ChangeLog";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ hexclover ];
+    platforms = platforms.linux;
+    mainProgram = "kdocker";
+  };
+})
diff --git a/pkgs/tools/X11/kdocker/default.nix b/pkgs/tools/X11/kdocker/default.nix
deleted file mode 100644
index 01c3b246f91f..000000000000
--- a/pkgs/tools/X11/kdocker/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  qmake,
-  wrapQtAppsHook,
-  libX11,
-  libXmu,
-  libXpm,
-  qtbase,
-  qtx11extras,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "kdocker";
-  version = "5.4";
-
-  src = fetchFromGitHub {
-    owner = "user-none";
-    repo = "KDocker";
-    rev = "${finalAttrs.version}";
-    hash = "sha256-CTz2M9nv5Rf1amnSpLiIUZLH9Q3te6ZyFNUzSGHdYJc=";
-  };
-
-  nativeBuildInputs = [
-    qmake
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    libX11
-    libXmu
-    libXpm
-    qtbase
-    qtx11extras
-  ];
-
-  prePatch = ''
-    for h in Xatom Xlib Xmu; do
-      sed -i "s|#include <$h|#include <X11/$h|" src/xlibutil.h src/{kdocker,scanner,trayitem,trayitemmanager}.cpp
-    done
-    for t in target icons desktop appdata; do
-      sed -i "s|$t.path = /usr|$t.path = $out|" kdocker.pro
-    done
-    sed -i "s|/etc/bash_completion.d|$out/share/bash-completion/completions|" kdocker.pro
-  '';
-
-  meta = with lib; {
-    description = "Dock any application into the system tray";
-    homepage = "https://github.com/user-none/KDocker";
-    changelog = "https://github.com/user-none/KDocker/blob/${finalAttrs.version}/ChangeLog";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ hexclover ];
-    platforms = platforms.linux;
-    mainProgram = "kdocker";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0a20ca33662c..c6c4130f0f34 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1007,8 +1007,6 @@ with pkgs;
 
   kanata-with-cmd = kanata.override { withCmd = true; };
 
-  kdocker = libsForQt5.callPackage ../tools/X11/kdocker { };
-
   ksnip = libsForQt5.callPackage ../tools/misc/ksnip { };
 
   linux-router-without-wifi = linux-router.override { useWifiDependencies = false; };
