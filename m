From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] apt-dater: move to by-name
Date: Sun, 29 Dec 2024 06:02:16 +0000
Message-ID: <369008.patch.3deb5fb407a1@nixpkgs.nixlore.dev>
In-Reply-To: <369008@nixpkgs.nixlore.dev>
References: <369008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369008/commits/3deb5fb407a1283954e49d6326651c0dceedf30e
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apt-dater/package.nix         | 67 +++++++++++++++++++
 .../package-management/apt-dater/default.nix  | 67 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 68 insertions(+), 68 deletions(-)
 create mode 100644 pkgs/by-name/ap/apt-dater/package.nix
 delete mode 100644 pkgs/tools/package-management/apt-dater/default.nix

diff --git a/pkgs/by-name/ap/apt-dater/package.nix b/pkgs/by-name/ap/apt-dater/package.nix
new file mode 100644
index 000000000000..0d01319ea762
--- /dev/null
+++ b/pkgs/by-name/ap/apt-dater/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  gettext,
+  xxd,
+  glib,
+  libxml2,
+  ncurses,
+  popt,
+  screen,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "apt-dater";
+  version = "1.0.4";
+
+  src = fetchFromGitHub {
+    owner = "DE-IBH";
+    repo = "apt-dater";
+    rev = "v${version}";
+    sha256 = "1r6gz9jkh1wxi11mcq5p9mqg0szclsaq8ic79vnfnbjdrmmdfi4y";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+    gettext
+    xxd
+  ];
+
+  buildInputs = [
+    libxml2
+    ncurses
+    glib
+    popt
+    screen
+  ];
+
+  configureFlags = [ "--disable-history" ];
+
+  prePatch = ''
+    substituteInPlace etc/Makefile.am \
+      --replace 02770 0770
+  '';
+
+  postPatch = ''
+    substituteInPlace configure.ac \
+      --replace "/usr/bin/screen" "${screen}/bin/screen"
+  '';
+
+  doCheck = true;
+
+  meta = with lib; {
+    homepage = "https://github.com/DE-IBH/apt-dater";
+    description = "Terminal-based remote package update manager";
+    longDescription = ''
+      Provides an ncurses frontend for managing package updates on a large
+      number of remote hosts using SSH. It supports Debian-based managed hosts
+      as well as rug (e.g. openSUSE) and yum (e.g. CentOS) based systems.
+    '';
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ c0bw3b ];
+  };
+}
diff --git a/pkgs/tools/package-management/apt-dater/default.nix b/pkgs/tools/package-management/apt-dater/default.nix
deleted file mode 100644
index 0d01319ea762..000000000000
--- a/pkgs/tools/package-management/apt-dater/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  pkg-config,
-  gettext,
-  xxd,
-  glib,
-  libxml2,
-  ncurses,
-  popt,
-  screen,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "apt-dater";
-  version = "1.0.4";
-
-  src = fetchFromGitHub {
-    owner = "DE-IBH";
-    repo = "apt-dater";
-    rev = "v${version}";
-    sha256 = "1r6gz9jkh1wxi11mcq5p9mqg0szclsaq8ic79vnfnbjdrmmdfi4y";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    autoreconfHook
-    gettext
-    xxd
-  ];
-
-  buildInputs = [
-    libxml2
-    ncurses
-    glib
-    popt
-    screen
-  ];
-
-  configureFlags = [ "--disable-history" ];
-
-  prePatch = ''
-    substituteInPlace etc/Makefile.am \
-      --replace 02770 0770
-  '';
-
-  postPatch = ''
-    substituteInPlace configure.ac \
-      --replace "/usr/bin/screen" "${screen}/bin/screen"
-  '';
-
-  doCheck = true;
-
-  meta = with lib; {
-    homepage = "https://github.com/DE-IBH/apt-dater";
-    description = "Terminal-based remote package update manager";
-    longDescription = ''
-      Provides an ncurses frontend for managing package updates on a large
-      number of remote hosts using SSH. It supports Debian-based managed hosts
-      as well as rug (e.g. openSUSE) and yum (e.g. CentOS) based systems.
-    '';
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ c0bw3b ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7baad67708f4..74dc255ca3dd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1727,7 +1727,7 @@ with pkgs;
     httpServer = true;
   };
 
-  apt-dater = callPackage ../tools/package-management/apt-dater {
+  apt-dater = callPackage ../by-name/ap/apt-dater {
     autoreconfHook = buildPackages.autoreconfHook269;
   };
 
