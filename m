From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] vista-fonts-chs: rename from vistafonts-chs
Date: Mon, 03 Feb 2025 08:08:13 +0000
Message-ID: <379048.patch.7e3f245b3c8a@nixpkgs.nixlore.dev>
In-Reply-To: <379048@nixpkgs.nixlore.dev>
References: <379048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379048/commits/7e3f245b3c8a8c67361d293e8ab88489f5c56ed4
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vista-fonts-chs/no-op.conf  |  9 ++++
 pkgs/by-name/vi/vista-fonts-chs/package.nix | 47 +++++++++++++++++++++
 pkgs/by-name/vi/vistafonts-chs/no-op.conf   |  9 ----
 pkgs/by-name/vi/vistafonts-chs/package.nix  | 47 ---------------------
 4 files changed, 56 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/by-name/vi/vista-fonts-chs/no-op.conf
 create mode 100644 pkgs/by-name/vi/vista-fonts-chs/package.nix
 delete mode 100644 pkgs/by-name/vi/vistafonts-chs/no-op.conf
 delete mode 100644 pkgs/by-name/vi/vistafonts-chs/package.nix

diff --git a/pkgs/by-name/vi/vista-fonts-chs/no-op.conf b/pkgs/by-name/vi/vista-fonts-chs/no-op.conf
new file mode 100644
index 000000000000..20d1b49d1580
--- /dev/null
+++ b/pkgs/by-name/vi/vista-fonts-chs/no-op.conf
@@ -0,0 +1,9 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <!-- This configuation is intentionally left empty in order to
+       override any other font package that may wish to set up an
+       alias for the @fontname@ font. If you actually do
+       want to have the alias then please change the priority of that
+       package; see the Nix manual page for nix-env for details. -->
+</fontconfig>
diff --git a/pkgs/by-name/vi/vista-fonts-chs/package.nix b/pkgs/by-name/vi/vista-fonts-chs/package.nix
new file mode 100644
index 000000000000..70491300ea74
--- /dev/null
+++ b/pkgs/by-name/vi/vista-fonts-chs/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  cabextract,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "vista-fonts-chs";
+  version = "1";
+
+  src = fetchurl {
+    url = "https://web.archive.org/web/20161221192937if_/http://download.microsoft.com/download/d/6/e/d6e2ff26-5821-4f35-a18b-78c963b1535d/VistaFont_CHS.EXE";
+    # Alternative mirror:
+    # http://www.eeo.cn/download/font/VistaFont_CHS.EXE
+    sha256 = "1qwm30b8aq9piyqv07hv8b5bac9ms40rsdf8pwix5dyk8020i8xi";
+  };
+
+  nativeBuildInputs = [ cabextract ];
+
+  unpackPhase = ''
+    cabextract --lowercase --filter '*.TTF' $src
+  '';
+
+  installPhase = ''
+    mkdir -p $out/share/fonts/truetype
+    cp *.ttf $out/share/fonts/truetype
+
+    # Set up no-op font configs to override any aliases set up by
+    # other packages.
+    mkdir -p $out/etc/fonts/conf.d
+    substitute ${./no-op.conf} $out/etc/fonts/conf.d/30-msyahei.conf \
+      --subst-var-by fontname "Microsoft YaHei"
+  '';
+
+  meta = {
+    description = "TrueType fonts from Microsoft Windows Vista For Simplified Chinese (Microsoft YaHei)";
+    homepage = "https://www.microsoft.com/typography/fonts/family.aspx?FID=350";
+    license = lib.licenses.unfree;
+    maintainers = [ lib.maintainers.ChengCat ];
+
+    # Set a non-zero priority to allow easy overriding of the
+    # fontconfig configuration files.
+    priority = 5;
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/by-name/vi/vistafonts-chs/no-op.conf b/pkgs/by-name/vi/vistafonts-chs/no-op.conf
deleted file mode 100644
index 20d1b49d1580..000000000000
--- a/pkgs/by-name/vi/vistafonts-chs/no-op.conf
+++ /dev/null
@@ -1,9 +0,0 @@
-<?xml version="1.0" encoding="UTF-8"?>
-<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
-<fontconfig>
-  <!-- This configuation is intentionally left empty in order to
-       override any other font package that may wish to set up an
-       alias for the @fontname@ font. If you actually do
-       want to have the alias then please change the priority of that
-       package; see the Nix manual page for nix-env for details. -->
-</fontconfig>
diff --git a/pkgs/by-name/vi/vistafonts-chs/package.nix b/pkgs/by-name/vi/vistafonts-chs/package.nix
deleted file mode 100644
index 70491300ea74..000000000000
--- a/pkgs/by-name/vi/vistafonts-chs/package.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchurl,
-  cabextract,
-}:
-
-stdenvNoCC.mkDerivation {
-  pname = "vista-fonts-chs";
-  version = "1";
-
-  src = fetchurl {
-    url = "https://web.archive.org/web/20161221192937if_/http://download.microsoft.com/download/d/6/e/d6e2ff26-5821-4f35-a18b-78c963b1535d/VistaFont_CHS.EXE";
-    # Alternative mirror:
-    # http://www.eeo.cn/download/font/VistaFont_CHS.EXE
-    sha256 = "1qwm30b8aq9piyqv07hv8b5bac9ms40rsdf8pwix5dyk8020i8xi";
-  };
-
-  nativeBuildInputs = [ cabextract ];
-
-  unpackPhase = ''
-    cabextract --lowercase --filter '*.TTF' $src
-  '';
-
-  installPhase = ''
-    mkdir -p $out/share/fonts/truetype
-    cp *.ttf $out/share/fonts/truetype
-
-    # Set up no-op font configs to override any aliases set up by
-    # other packages.
-    mkdir -p $out/etc/fonts/conf.d
-    substitute ${./no-op.conf} $out/etc/fonts/conf.d/30-msyahei.conf \
-      --subst-var-by fontname "Microsoft YaHei"
-  '';
-
-  meta = {
-    description = "TrueType fonts from Microsoft Windows Vista For Simplified Chinese (Microsoft YaHei)";
-    homepage = "https://www.microsoft.com/typography/fonts/family.aspx?FID=350";
-    license = lib.licenses.unfree;
-    maintainers = [ lib.maintainers.ChengCat ];
-
-    # Set a non-zero priority to allow easy overriding of the
-    # fontconfig configuration files.
-    priority = 5;
-    platforms = lib.platforms.all;
-  };
-}
