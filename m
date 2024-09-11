From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] immersed-vr: rename to immersed
Date: Wed, 11 Sep 2024 22:52:40 +0000
Message-ID: <341266.patch.6c833c59ad28@nixpkgs.nixlore.dev>
In-Reply-To: <341266@nixpkgs.nixlore.dev>
References: <341266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341266/commits/6c833c59ad286c1ea6373ed5a5d491c0c531b337
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immersed-vr/darwin.nix  | 27 -------------------
 pkgs/by-name/im/immersed-vr/linux.nix   |  9 -------
 pkgs/by-name/im/immersed-vr/package.nix | 36 -------------------------
 pkgs/by-name/im/immersed/darwin.nix     | 27 +++++++++++++++++++
 pkgs/by-name/im/immersed/linux.nix      |  9 +++++++
 pkgs/by-name/im/immersed/package.nix    | 36 +++++++++++++++++++++++++
 pkgs/top-level/aliases.nix              |  1 +
 7 files changed, 73 insertions(+), 72 deletions(-)
 delete mode 100644 pkgs/by-name/im/immersed-vr/darwin.nix
 delete mode 100644 pkgs/by-name/im/immersed-vr/linux.nix
 delete mode 100644 pkgs/by-name/im/immersed-vr/package.nix
 create mode 100644 pkgs/by-name/im/immersed/darwin.nix
 create mode 100644 pkgs/by-name/im/immersed/linux.nix
 create mode 100644 pkgs/by-name/im/immersed/package.nix

diff --git a/pkgs/by-name/im/immersed-vr/darwin.nix b/pkgs/by-name/im/immersed-vr/darwin.nix
deleted file mode 100644
index c43d92ccfda1..000000000000
--- a/pkgs/by-name/im/immersed-vr/darwin.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ stdenv
-, pname
-, version
-, src
-, meta
-, undmg
-}:
-
-stdenv.mkDerivation {
-  inherit pname version src meta;
-
-  nativeBuildInputs = [ undmg ];
-
-  sourceRoot = ".";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/Applications
-    cp -r *.app $out/Applications
-
-    runHook postInstall
-  '';
-
-  # Immersed is notarized.
-  dontFixup = true;
-}
diff --git a/pkgs/by-name/im/immersed-vr/linux.nix b/pkgs/by-name/im/immersed-vr/linux.nix
deleted file mode 100644
index 60d19900afc9..000000000000
--- a/pkgs/by-name/im/immersed-vr/linux.nix
+++ /dev/null
@@ -1,9 +0,0 @@
-{ pname
-, version
-, src
-, meta
-, appimageTools
-}:
-appimageTools.wrapType2 {
-  inherit pname version src meta;
-}
diff --git a/pkgs/by-name/im/immersed-vr/package.nix b/pkgs/by-name/im/immersed-vr/package.nix
deleted file mode 100644
index 874cac3bf5d6..000000000000
--- a/pkgs/by-name/im/immersed-vr/package.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib
-, appimageTools
-, callPackage
-, fetchurl
-, stdenv
-}:
-let
-  pname = "immersed-vr";
-  version = "10.5.0";
-
-  sources = rec {
-    x86_64-linux = {
-      url = "https://web.archive.org/web/20240909144905if_/https://static.immersed.com/dl/Immersed-x86_64.AppImage";
-      hash = "sha256-/fc/URYJZftZPyVicmZjyvcGPLaHrnlsrERlQFN5E98=";
-    };
-    x86_64-darwin = {
-      url = "https://web.archive.org/web/20240910022037if_/https://static.immersed.com/dl/Immersed.dmg";
-      hash = "sha256-UkfB151bX0D5k0IBZczh36TWOOYJbBe5e6LIErON214=";
-    };
-    aarch64-darwin = x86_64-darwin;
-  };
-
-  src = fetchurl (sources.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}"));
-
-  meta = with lib; {
-    description = "VR coworking platform";
-    homepage = "https://immersed.com";
-    license = licenses.unfree;
-    maintainers = with maintainers; [ haruki7049 pandapip1 ];
-    platforms = builtins.attrNames sources;
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-  };
-
-in if stdenv.hostPlatform.isDarwin
-then callPackage ./darwin.nix { inherit pname version src meta; }
-else callPackage ./linux.nix { inherit pname version src meta; }
diff --git a/pkgs/by-name/im/immersed/darwin.nix b/pkgs/by-name/im/immersed/darwin.nix
new file mode 100644
index 000000000000..c43d92ccfda1
--- /dev/null
+++ b/pkgs/by-name/im/immersed/darwin.nix
@@ -0,0 +1,27 @@
+{ stdenv
+, pname
+, version
+, src
+, meta
+, undmg
+}:
+
+stdenv.mkDerivation {
+  inherit pname version src meta;
+
+  nativeBuildInputs = [ undmg ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r *.app $out/Applications
+
+    runHook postInstall
+  '';
+
+  # Immersed is notarized.
+  dontFixup = true;
+}
diff --git a/pkgs/by-name/im/immersed/linux.nix b/pkgs/by-name/im/immersed/linux.nix
new file mode 100644
index 000000000000..60d19900afc9
--- /dev/null
+++ b/pkgs/by-name/im/immersed/linux.nix
@@ -0,0 +1,9 @@
+{ pname
+, version
+, src
+, meta
+, appimageTools
+}:
+appimageTools.wrapType2 {
+  inherit pname version src meta;
+}
diff --git a/pkgs/by-name/im/immersed/package.nix b/pkgs/by-name/im/immersed/package.nix
new file mode 100644
index 000000000000..874cac3bf5d6
--- /dev/null
+++ b/pkgs/by-name/im/immersed/package.nix
@@ -0,0 +1,36 @@
+{ lib
+, appimageTools
+, callPackage
+, fetchurl
+, stdenv
+}:
+let
+  pname = "immersed-vr";
+  version = "10.5.0";
+
+  sources = rec {
+    x86_64-linux = {
+      url = "https://web.archive.org/web/20240909144905if_/https://static.immersed.com/dl/Immersed-x86_64.AppImage";
+      hash = "sha256-/fc/URYJZftZPyVicmZjyvcGPLaHrnlsrERlQFN5E98=";
+    };
+    x86_64-darwin = {
+      url = "https://web.archive.org/web/20240910022037if_/https://static.immersed.com/dl/Immersed.dmg";
+      hash = "sha256-UkfB151bX0D5k0IBZczh36TWOOYJbBe5e6LIErON214=";
+    };
+    aarch64-darwin = x86_64-darwin;
+  };
+
+  src = fetchurl (sources.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}"));
+
+  meta = with lib; {
+    description = "VR coworking platform";
+    homepage = "https://immersed.com";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ haruki7049 pandapip1 ];
+    platforms = builtins.attrNames sources;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+  };
+
+in if stdenv.hostPlatform.isDarwin
+then callPackage ./darwin.nix { inherit pname version src meta; }
+else callPackage ./linux.nix { inherit pname version src meta; }
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 88b828c32cbe..4bfa1a438dd8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -718,6 +718,7 @@ mapAliases {
   imagemagick7 = imagemagick; # Added 2021-02-22
   imagemagick7_light = imagemagick_light; # Added 2021-02-22
   imlib = throw "imlib has been dropped due to the lack of maintenance from upstream since 2004"; # Added 2023-01-04
+  immersed-vr = lib.warn "'immersed-vr' has been renamed to 'immersed'" immersed; # Added 2024-08-11
   indiepass-desktop = throw "indiepass-desktop has been dropped because it does not work with recent Electron versions"; # Added 2024-03-14
   indigenous-desktop = throw "'indigenous-desktop' has been renamed to/replaced by 'indiepass-desktop'"; # Added 2023-11-08
   input-utils = throw "The input-utils package was dropped since it was unmaintained."; # Added 2024-06-21
