From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] vista-fonts-cht: rename from vistafonts-cht
Date: Mon, 03 Feb 2025 08:08:14 +0000
Message-ID: <379048.patch.e9bea73c410b@nixpkgs.nixlore.dev>
In-Reply-To: <379048@nixpkgs.nixlore.dev>
References: <379048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379048/commits/e9bea73c410bddc3aba0685b3ca7b2df17a77481
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vista-fonts-cht/no-op.conf  |  9 +++++
 pkgs/by-name/vi/vista-fonts-cht/package.nix | 45 +++++++++++++++++++++
 pkgs/by-name/vi/vistafonts-cht/no-op.conf   |  9 -----
 pkgs/by-name/vi/vistafonts-cht/package.nix  | 45 ---------------------
 pkgs/top-level/aliases.nix                  |  2 +
 5 files changed, 56 insertions(+), 54 deletions(-)
 create mode 100644 pkgs/by-name/vi/vista-fonts-cht/no-op.conf
 create mode 100644 pkgs/by-name/vi/vista-fonts-cht/package.nix
 delete mode 100644 pkgs/by-name/vi/vistafonts-cht/no-op.conf
 delete mode 100644 pkgs/by-name/vi/vistafonts-cht/package.nix

diff --git a/pkgs/by-name/vi/vista-fonts-cht/no-op.conf b/pkgs/by-name/vi/vista-fonts-cht/no-op.conf
new file mode 100644
index 000000000000..3f8a9b9b5444
--- /dev/null
+++ b/pkgs/by-name/vi/vista-fonts-cht/no-op.conf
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
diff --git a/pkgs/by-name/vi/vista-fonts-cht/package.nix b/pkgs/by-name/vi/vista-fonts-cht/package.nix
new file mode 100644
index 000000000000..593df81676f2
--- /dev/null
+++ b/pkgs/by-name/vi/vista-fonts-cht/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  cabextract,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "vista-fonts-cht";
+  version = "1";
+
+  src = fetchurl {
+    url = "https://download.microsoft.com/download/7/6/b/76bd7a77-be02-47f3-8472-fa1de7eda62f/VistaFont_CHT.EXE";
+    sha256 = "sha256-fSnbbxlMPzbhFSQyKxQaS5paiWji8njK7tS8Eppsj6g=";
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
+    substitute ${./no-op.conf} $out/etc/fonts/conf.d/30-msjhenghei.conf \
+      --subst-var-by fontname "Microsoft JhengHei"
+  '';
+
+  meta = with lib; {
+    description = "TrueType fonts from Microsoft Windows Vista For Traditional Chinese (Microsoft JhengHei)";
+    homepage = "https://www.microsoft.com/typography/fonts/family.aspx";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ atkinschang ];
+
+    # Set a non-zero priority to allow easy overriding of the
+    # fontconfig configuration files.
+    priority = 5;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/by-name/vi/vistafonts-cht/no-op.conf b/pkgs/by-name/vi/vistafonts-cht/no-op.conf
deleted file mode 100644
index 3f8a9b9b5444..000000000000
--- a/pkgs/by-name/vi/vistafonts-cht/no-op.conf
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
diff --git a/pkgs/by-name/vi/vistafonts-cht/package.nix b/pkgs/by-name/vi/vistafonts-cht/package.nix
deleted file mode 100644
index 593df81676f2..000000000000
--- a/pkgs/by-name/vi/vistafonts-cht/package.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchurl,
-  cabextract,
-}:
-
-stdenvNoCC.mkDerivation {
-  pname = "vista-fonts-cht";
-  version = "1";
-
-  src = fetchurl {
-    url = "https://download.microsoft.com/download/7/6/b/76bd7a77-be02-47f3-8472-fa1de7eda62f/VistaFont_CHT.EXE";
-    sha256 = "sha256-fSnbbxlMPzbhFSQyKxQaS5paiWji8njK7tS8Eppsj6g=";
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
-    substitute ${./no-op.conf} $out/etc/fonts/conf.d/30-msjhenghei.conf \
-      --subst-var-by fontname "Microsoft JhengHei"
-  '';
-
-  meta = with lib; {
-    description = "TrueType fonts from Microsoft Windows Vista For Traditional Chinese (Microsoft JhengHei)";
-    homepage = "https://www.microsoft.com/typography/fonts/family.aspx";
-    license = licenses.unfree;
-    maintainers = with maintainers; [ atkinschang ];
-
-    # Set a non-zero priority to allow easy overriding of the
-    # fontconfig configuration files.
-    priority = 5;
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 473f8667de85..513169651b17 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1483,6 +1483,8 @@ mapAliases {
   viper4linux = throw "'viper4linux' was removed as it is broken and not maintained upstream"; # Added 2024-12-16
   virtscreen = throw "'virtscreen' has been removed, as it was broken and unmaintained"; # Added 2024-10-17
   vistafonts = vista-fonts; # Added 2025-02-03
+  vistafonts-chs = vista-fonts-chs; # Added 2025-02-03
+  vistafonts-cht = vista-fonts-cht; # Added 2025-02-03
   vkBasalt = vkbasalt; # Added 2022-11-22
   vkdt-wayland = vkdt; # Added 2024-04-19
   void = throw "'void' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
