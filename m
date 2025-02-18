From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tail-tray: init at 0.2.13
Date: Tue, 18 Feb 2025 10:15:43 +0000
Message-ID: <383072.patch.0198643093fb@nixpkgs.nixlore.dev>
In-Reply-To: <383072@nixpkgs.nixlore.dev>
References: <383072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383072/commits/0198643093fb97007faffb1cf83d3442dc3cc7df
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dfd2eb6184e0246066512b120f3e33bc77025235)
---
 pkgs/by-name/ta/tail-tray/desktop.patch | 16 +++++++++
 pkgs/by-name/ta/tail-tray/package.nix   | 45 +++++++++++++++++++++++++
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/ta/tail-tray/desktop.patch
 create mode 100644 pkgs/by-name/ta/tail-tray/package.nix

diff --git a/pkgs/by-name/ta/tail-tray/desktop.patch b/pkgs/by-name/ta/tail-tray/desktop.patch
new file mode 100644
index 000000000000..56162f2f4c01
--- /dev/null
+++ b/pkgs/by-name/ta/tail-tray/desktop.patch
@@ -0,0 +1,16 @@
+diff --git a/tail-tray.desktop.in b/tail-tray.desktop.in
+index 2d1c7be..5e859ae 100644
+--- a/tail-tray.desktop.in
++++ b/tail-tray.desktop.in
+@@ -2,8 +2,8 @@
+ Name=Tail Tray
+ GenericName=Tail Tray
+ Comment=Tailscale Tray Application
+-Exec=@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_BINDIR@/tail-tray
+-Icon=@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_DATAROOTDIR@/icons/hicolor/128x128/apps/tailscale.png
++Exec=@CMAKE_INSTALL_PREFIX@/bin/tail-tray
++Icon=@CMAKE_INSTALL_PREFIX@/share/icons/hicolor/128x128/apps/tailscale.png
+ Type=Application
+ Categories=Qt;KDE;Utility;X-Networking;X-Internet;X-VPN;
+ StartupNotify=true
+
diff --git a/pkgs/by-name/ta/tail-tray/package.nix b/pkgs/by-name/ta/tail-tray/package.nix
new file mode 100644
index 000000000000..42d010639c23
--- /dev/null
+++ b/pkgs/by-name/ta/tail-tray/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchFromGitHub,
+  davfs2,
+  cmake,
+  stdenv,
+  fetchpatch,
+  pkg-config,
+  kdePackages,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "tail-tray";
+  version = "0.2.13";
+
+  src = fetchFromGitHub {
+    owner = "SneWs";
+    repo = "tail-tray";
+    tag = "v${version}";
+    sha256 = "sha256-BzE32XvDEdlS5D8XjZ4m2OEn+6nS0F7oJYX/a/UKhJ4=";
+  };
+
+  nativeBuildInputs = with kdePackages; [
+    wrapQtAppsHook
+    qttools
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = with kdePackages; [
+    qtbase
+    davfs2
+  ];
+
+  patches = [ ./desktop.patch ];
+
+  meta = {
+    description = "Tray icon to manage Tailscale";
+    homepage = "https://github.com/SneWs/tail-tray";
+    changelog = "https://github.com/SneWs/tail-tray/releases/tag/${version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ Svenum ];
+    platforms = lib.platforms.linux;
+  };
+}
