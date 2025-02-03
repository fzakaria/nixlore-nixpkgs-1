From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] vista-fonts: rename from vistafonts
Date: Mon, 03 Feb 2025 08:08:12 +0000
Message-ID: <379048.patch.c98078e81373@nixpkgs.nixlore.dev>
In-Reply-To: <379048@nixpkgs.nixlore.dev>
References: <379048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379048/commits/c98078e813739fcef438a2299564becc72585fd8
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vista-fonts/no-op.conf  |  9 +++++
 pkgs/by-name/vi/vista-fonts/package.nix | 47 +++++++++++++++++++++++++
 pkgs/by-name/vi/vistafonts/no-op.conf   |  9 -----
 pkgs/by-name/vi/vistafonts/package.nix  | 47 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 5 files changed, 57 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/by-name/vi/vista-fonts/no-op.conf
 create mode 100644 pkgs/by-name/vi/vista-fonts/package.nix
 delete mode 100644 pkgs/by-name/vi/vistafonts/no-op.conf
 delete mode 100644 pkgs/by-name/vi/vistafonts/package.nix

diff --git a/pkgs/by-name/vi/vista-fonts/no-op.conf b/pkgs/by-name/vi/vista-fonts/no-op.conf
new file mode 100644
index 000000000000..3f8a9b9b5444
--- /dev/null
+++ b/pkgs/by-name/vi/vista-fonts/no-op.conf
@@ -0,0 +1,9 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <!-- This configuation is intentionally left empty in order to
+       override any other font package that may wish to set up an
+       alias for the Microsoft @fontname@ font. If you actually do
+       want to have the alias then please change the priority of that
+       package; see the Nix manual page for nix-env for details. -->
+</fontconfig>
diff --git a/pkgs/by-name/vi/vista-fonts/package.nix b/pkgs/by-name/vi/vista-fonts/package.nix
new file mode 100644
index 000000000000..d6f88cc17710
--- /dev/null
+++ b/pkgs/by-name/vi/vista-fonts/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  cabextract,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "vista-fonts";
+  version = "1";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/mscorefonts2/cabs/PowerPointViewer.exe";
+    sha256 = "07vhjdw8iip7gxk6wvp4myhvbn9619g10j9qvpbzz4ihima57ry4";
+  };
+
+  nativeBuildInputs = [ cabextract ];
+
+  unpackPhase = ''
+    cabextract --lowercase --filter ppviewer.cab $src
+    cabextract --lowercase --filter '*.TTF' ppviewer.cab
+    cabextract --lowercase --filter '*.TTC' ppviewer.cab
+  '';
+
+  installPhase = ''
+    mkdir -p $out/share/fonts/truetype
+    cp *.ttf *.ttc $out/share/fonts/truetype
+
+    # Set up no-op font configs to override any aliases set up by
+    # other packages.
+    mkdir -p $out/etc/fonts/conf.d
+    for name in Calibri Cambria Candara Consolas Constantia Corbel ; do
+      substitute ${./no-op.conf} $out/etc/fonts/conf.d/30-''${name,,}.conf \
+        --subst-var-by fontname $name
+    done
+  '';
+
+  meta = {
+    description = "Some TrueType fonts from Microsoft Windows Vista (Calibri, Cambria, Candara, Consolas, Constantia, Corbel)";
+    homepage = "http://www.microsoft.com/typography/ClearTypeFonts.mspx";
+    license = lib.licenses.unfree; # haven't read the EULA, but we probably can't redistribute these files, so...
+
+    # Set a non-zero priority to allow easy overriding of the
+    # fontconfig configuration files.
+    priority = 5;
+  };
+}
diff --git a/pkgs/by-name/vi/vistafonts/no-op.conf b/pkgs/by-name/vi/vistafonts/no-op.conf
deleted file mode 100644
index 3f8a9b9b5444..000000000000
--- a/pkgs/by-name/vi/vistafonts/no-op.conf
+++ /dev/null
@@ -1,9 +0,0 @@
-<?xml version="1.0" encoding="UTF-8"?>
-<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
-<fontconfig>
-  <!-- This configuation is intentionally left empty in order to
-       override any other font package that may wish to set up an
-       alias for the Microsoft @fontname@ font. If you actually do
-       want to have the alias then please change the priority of that
-       package; see the Nix manual page for nix-env for details. -->
-</fontconfig>
diff --git a/pkgs/by-name/vi/vistafonts/package.nix b/pkgs/by-name/vi/vistafonts/package.nix
deleted file mode 100644
index d6f88cc17710..000000000000
--- a/pkgs/by-name/vi/vistafonts/package.nix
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
-  pname = "vista-fonts";
-  version = "1";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/mscorefonts2/cabs/PowerPointViewer.exe";
-    sha256 = "07vhjdw8iip7gxk6wvp4myhvbn9619g10j9qvpbzz4ihima57ry4";
-  };
-
-  nativeBuildInputs = [ cabextract ];
-
-  unpackPhase = ''
-    cabextract --lowercase --filter ppviewer.cab $src
-    cabextract --lowercase --filter '*.TTF' ppviewer.cab
-    cabextract --lowercase --filter '*.TTC' ppviewer.cab
-  '';
-
-  installPhase = ''
-    mkdir -p $out/share/fonts/truetype
-    cp *.ttf *.ttc $out/share/fonts/truetype
-
-    # Set up no-op font configs to override any aliases set up by
-    # other packages.
-    mkdir -p $out/etc/fonts/conf.d
-    for name in Calibri Cambria Candara Consolas Constantia Corbel ; do
-      substitute ${./no-op.conf} $out/etc/fonts/conf.d/30-''${name,,}.conf \
-        --subst-var-by fontname $name
-    done
-  '';
-
-  meta = {
-    description = "Some TrueType fonts from Microsoft Windows Vista (Calibri, Cambria, Candara, Consolas, Constantia, Corbel)";
-    homepage = "http://www.microsoft.com/typography/ClearTypeFonts.mspx";
-    license = lib.licenses.unfree; # haven't read the EULA, but we probably can't redistribute these files, so...
-
-    # Set a non-zero priority to allow easy overriding of the
-    # fontconfig configuration files.
-    priority = 5;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 403a59eaad18..473f8667de85 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1482,6 +1482,7 @@ mapAliases {
   viper4linux-gui = throw "'viper4linux-gui' was removed as it is broken and not maintained upstream"; # Added 2024-12-16
   viper4linux = throw "'viper4linux' was removed as it is broken and not maintained upstream"; # Added 2024-12-16
   virtscreen = throw "'virtscreen' has been removed, as it was broken and unmaintained"; # Added 2024-10-17
+  vistafonts = vista-fonts; # Added 2025-02-03
   vkBasalt = vkbasalt; # Added 2022-11-22
   vkdt-wayland = vkdt; # Added 2024-04-19
   void = throw "'void' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
