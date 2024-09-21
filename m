From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] gromit-mpx: move to pkgs/by-name
Date: Sat, 21 Sep 2024 16:49:08 +0000
Message-ID: <343538.patch.e12990f31e93@nixpkgs.nixlore.dev>
In-Reply-To: <343538@nixpkgs.nixlore.dev>
References: <343538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343538/commits/e12990f31e931f27156189db90d439e477eb9fe6
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gromit-mpx/package.nix     | 64 ++++++++++++++++++++++
 pkgs/tools/graphics/gromit-mpx/default.nix | 64 ----------------------
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 64 insertions(+), 66 deletions(-)
 create mode 100644 pkgs/by-name/gr/gromit-mpx/package.nix
 delete mode 100644 pkgs/tools/graphics/gromit-mpx/default.nix

diff --git a/pkgs/by-name/gr/gromit-mpx/package.nix b/pkgs/by-name/gr/gromit-mpx/package.nix
new file mode 100644
index 000000000000..9512275d6a7e
--- /dev/null
+++ b/pkgs/by-name/gr/gromit-mpx/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  gtk3,
+  glib,
+  pcre,
+  libappindicator-gtk3,
+  libpthreadstubs,
+  xorg,
+  libxkbcommon,
+  libepoxy,
+  at-spi2-core,
+  dbus,
+  libdbusmenu,
+  wrapGAppsHook3,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gromit-mpx";
+  version = "1.6.0";
+
+  src = fetchFromGitHub {
+    owner = "bk138";
+    repo = "gromit-mpx";
+    rev = version;
+    sha256 = "sha256-olDQGw0qDWwXpqRopVoEPDXLRpFiiBo+/jiVeL7R6QA=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk3
+    glib
+    pcre
+    libappindicator-gtk3
+    libpthreadstubs
+    xorg.libXdmcp
+    libxkbcommon
+    libepoxy
+    at-spi2-core
+    dbus
+    libdbusmenu
+  ];
+
+  meta = with lib; {
+    description = "Desktop annotation tool";
+    longDescription = ''
+      Gromit-MPX (GRaphics Over MIscellaneous Things) is a small tool
+      to make annotations on the screen.
+    '';
+    homepage = "https://github.com/bk138/gromit-mpx";
+    maintainers = with maintainers; [ pjones ];
+    platforms = platforms.linux;
+    license = licenses.gpl2Plus;
+    mainProgram = "gromit-mpx";
+  };
+}
diff --git a/pkgs/tools/graphics/gromit-mpx/default.nix b/pkgs/tools/graphics/gromit-mpx/default.nix
deleted file mode 100644
index 9512275d6a7e..000000000000
--- a/pkgs/tools/graphics/gromit-mpx/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  gtk3,
-  glib,
-  pcre,
-  libappindicator-gtk3,
-  libpthreadstubs,
-  xorg,
-  libxkbcommon,
-  libepoxy,
-  at-spi2-core,
-  dbus,
-  libdbusmenu,
-  wrapGAppsHook3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gromit-mpx";
-  version = "1.6.0";
-
-  src = fetchFromGitHub {
-    owner = "bk138";
-    repo = "gromit-mpx";
-    rev = version;
-    sha256 = "sha256-olDQGw0qDWwXpqRopVoEPDXLRpFiiBo+/jiVeL7R6QA=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    gtk3
-    glib
-    pcre
-    libappindicator-gtk3
-    libpthreadstubs
-    xorg.libXdmcp
-    libxkbcommon
-    libepoxy
-    at-spi2-core
-    dbus
-    libdbusmenu
-  ];
-
-  meta = with lib; {
-    description = "Desktop annotation tool";
-    longDescription = ''
-      Gromit-MPX (GRaphics Over MIscellaneous Things) is a small tool
-      to make annotations on the screen.
-    '';
-    homepage = "https://github.com/bk138/gromit-mpx";
-    maintainers = with maintainers; [ pjones ];
-    platforms = platforms.linux;
-    license = licenses.gpl2Plus;
-    mainProgram = "gromit-mpx";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 77fe94b6cce0..d5b981d447a5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8253,8 +8253,6 @@ with pkgs;
 
   groff = callPackage ../tools/text/groff { };
 
-  gromit-mpx = callPackage ../tools/graphics/gromit-mpx { };
-
   gron = callPackage ../development/tools/gron { };
 
   groonga = callPackage ../servers/search/groonga { };
