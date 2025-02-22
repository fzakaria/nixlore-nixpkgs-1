From: "John Chadwick" <john@jchw.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makemkv: migrate to by-name
Date: Sat, 22 Feb 2025 17:59:01 +0000
Message-ID: <384305.patch.cf9c59527b04@nixpkgs.nixlore.dev>
In-Reply-To: <384305@nixpkgs.nixlore.dev>
References: <384305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384305/commits/cf9c59527b042f4502a7b4ea5b484bfbc4e5c6ca
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/makemkv/default.nix | 138 --------------------
 pkgs/applications/video/makemkv/r13y.patch  |  13 --
 pkgs/by-name/ma/makemkv/package.nix         | 137 +++++++++++++++++++
 pkgs/by-name/ma/makemkv/r13y.patch          |  13 ++
 pkgs/top-level/all-packages.nix             |   2 -
 5 files changed, 150 insertions(+), 153 deletions(-)
 delete mode 100644 pkgs/applications/video/makemkv/default.nix
 delete mode 100644 pkgs/applications/video/makemkv/r13y.patch
 create mode 100644 pkgs/by-name/ma/makemkv/package.nix
 create mode 100644 pkgs/by-name/ma/makemkv/r13y.patch

diff --git a/pkgs/applications/video/makemkv/default.nix b/pkgs/applications/video/makemkv/default.nix
deleted file mode 100644
index f8fbb83d35c4..000000000000
--- a/pkgs/applications/video/makemkv/default.nix
+++ /dev/null
@@ -1,138 +0,0 @@
-{
-  autoPatchelfHook,
-  common-updater-scripts,
-  curl,
-  fetchurl,
-  ffmpeg,
-  lib,
-  mkDerivation,
-  openssl,
-  pkg-config,
-  qtbase,
-  rubyPackages,
-  writeShellApplication,
-  zlib,
-
-  withJava ? true,
-  jre_headless,
-}:
-
-let
-  version = "1.17.9";
-  # Using two URLs as the first one will break as soon as a new version is released
-  src_bin = fetchurl {
-    urls = [
-      "http://www.makemkv.com/download/makemkv-bin-${version}.tar.gz"
-      "http://www.makemkv.com/download/old/makemkv-bin-${version}.tar.gz"
-    ];
-    hash = "sha256-q87cvHBzUQRF4wO/ZA07kbGrok0Bkj1BGTi/4i0s1Hs=";
-  };
-  src_oss = fetchurl {
-    urls = [
-      "http://www.makemkv.com/download/makemkv-oss-${version}.tar.gz"
-      "http://www.makemkv.com/download/old/makemkv-oss-${version}.tar.gz"
-    ];
-    hash = "sha256-JrEV5rpJNRgbXqiKLNUZZtWbZyR44EMTd1kSKVGLZ6o=";
-  };
-in
-mkDerivation {
-  pname = "makemkv";
-  inherit version;
-
-  srcs = [
-    src_bin
-    src_oss
-  ];
-
-  sourceRoot = "makemkv-oss-${version}";
-
-  patches = [ ./r13y.patch ];
-
-  enableParallelBuilding = true;
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    pkg-config
-  ];
-
-  buildInputs = [
-    ffmpeg
-    openssl
-    qtbase
-    zlib
-  ];
-
-  runtimeDependencies = [ (lib.getLib curl) ];
-
-  qtWrapperArgs =
-    let
-      binPath = lib.makeBinPath [ jre_headless ];
-    in
-    lib.optionals withJava [ "--prefix PATH : ${binPath}" ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm555 -t $out/bin                              out/makemkv out/mmccextr out/mmgplsrv ../makemkv-bin-${version}/bin/amd64/makemkvcon
-    install -D     -t $out/lib                              out/lib{driveio,makemkv,mmbd}.so.*
-    install -D     -t $out/share/MakeMKV                    ../makemkv-bin-${version}/src/share/*
-    install -Dm444 -t $out/share/applications               ../makemkv-oss-${version}/makemkvgui/share/makemkv.desktop
-    install -Dm444 -t $out/share/icons/hicolor/16x16/apps   ../makemkv-oss-${version}/makemkvgui/share/icons/16x16/*
-    install -Dm444 -t $out/share/icons/hicolor/32x32/apps   ../makemkv-oss-${version}/makemkvgui/share/icons/32x32/*
-    install -Dm444 -t $out/share/icons/hicolor/64x64/apps   ../makemkv-oss-${version}/makemkvgui/share/icons/64x64/*
-    install -Dm444 -t $out/share/icons/hicolor/128x128/apps ../makemkv-oss-${version}/makemkvgui/share/icons/128x128/*
-    install -Dm444 -t $out/share/icons/hicolor/256x256/apps ../makemkv-oss-${version}/makemkvgui/share/icons/256x256/*
-
-    runHook postInstall
-  '';
-
-  passthru = {
-    srcs = {
-      inherit src_bin src_oss;
-    };
-    updateScript = lib.getExe (writeShellApplication {
-      name = "update-makemkv";
-      runtimeInputs = [
-        common-updater-scripts
-        curl
-        rubyPackages.nokogiri
-      ];
-      text = ''
-        get_version() {
-          # shellcheck disable=SC2016
-          curl --fail --silent 'https://forum.makemkv.com/forum/viewtopic.php?f=3&t=224' \
-            | nokogiri -e 'puts $_.css("head title").first.text.match(/\bMakeMKV (\d+\.\d+\.\d+) /)[1]'
-        }
-        oldVersion=${lib.escapeShellArg version}
-        newVersion=$(get_version)
-        if [[ $oldVersion == "$newVersion" ]]; then
-          echo "$0: New version same as old version, nothing to do." >&2
-          exit
-        fi
-        update-source-version makemkv "$newVersion" --source-key=passthru.srcs.src_bin
-        update-source-version makemkv "$newVersion" --source-key=passthru.srcs.src_oss --ignore-same-version
-      '';
-    });
-  };
-
-  meta = with lib; {
-    description = "Convert blu-ray and dvd to mkv";
-    longDescription = ''
-      makemkv is a one-click QT application that transcodes an encrypted
-      blu-ray or DVD disc into a more portable set of mkv files, preserving
-      subtitles, chapter marks, all video and audio tracks.
-
-      Program is time-limited -- it will stop functioning after 60 days. You
-      can always download the latest version from makemkv.com that will reset the
-      expiration date.
-    '';
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = [
-      licenses.unfree
-      licenses.lgpl21
-    ];
-    homepage = "http://makemkv.com";
-    platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ jchw ];
-  };
-}
diff --git a/pkgs/applications/video/makemkv/r13y.patch b/pkgs/applications/video/makemkv/r13y.patch
deleted file mode 100644
index fa980611997b..000000000000
--- a/pkgs/applications/video/makemkv/r13y.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/Makefile.in b/Makefile.in
-index 61c47fc..e08ffac 100644
---- a/Makefile.in
-+++ b/Makefile.in
-@@ -27,7 +27,7 @@ INSTALL=@INSTALL@
- OBJCOPY=@OBJCOPY@
- LD=@LD@
- BUILDINFO_ARCH_NAME=$(shell $(GCC) -dumpmachine)
--BUILDINFO_BUILD_DATE=$(shell date)
-+BUILDINFO_BUILD_DATE=$(shell date -d @${SOURCE_DATE_EPOCH})
- 
- top_srcdir ?= .
- INCF=-I$(top_srcdir)/
diff --git a/pkgs/by-name/ma/makemkv/package.nix b/pkgs/by-name/ma/makemkv/package.nix
new file mode 100644
index 000000000000..5832860a7303
--- /dev/null
+++ b/pkgs/by-name/ma/makemkv/package.nix
@@ -0,0 +1,137 @@
+{
+  autoPatchelfHook,
+  common-updater-scripts,
+  curl,
+  fetchurl,
+  ffmpeg,
+  lib,
+  libsForQt5,
+  openssl,
+  pkg-config,
+  rubyPackages,
+  writeShellApplication,
+  zlib,
+
+  withJava ? true,
+  jre_headless,
+}:
+
+let
+  version = "1.17.9";
+  # Using two URLs as the first one will break as soon as a new version is released
+  src_bin = fetchurl {
+    urls = [
+      "http://www.makemkv.com/download/makemkv-bin-${version}.tar.gz"
+      "http://www.makemkv.com/download/old/makemkv-bin-${version}.tar.gz"
+    ];
+    hash = "sha256-q87cvHBzUQRF4wO/ZA07kbGrok0Bkj1BGTi/4i0s1Hs=";
+  };
+  src_oss = fetchurl {
+    urls = [
+      "http://www.makemkv.com/download/makemkv-oss-${version}.tar.gz"
+      "http://www.makemkv.com/download/old/makemkv-oss-${version}.tar.gz"
+    ];
+    hash = "sha256-JrEV5rpJNRgbXqiKLNUZZtWbZyR44EMTd1kSKVGLZ6o=";
+  };
+in
+libsForQt5.mkDerivation {
+  pname = "makemkv";
+  inherit version;
+
+  srcs = [
+    src_bin
+    src_oss
+  ];
+
+  sourceRoot = "makemkv-oss-${version}";
+
+  patches = [ ./r13y.patch ];
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    ffmpeg
+    openssl
+    libsForQt5.qtbase
+    zlib
+  ];
+
+  runtimeDependencies = [ (lib.getLib curl) ];
+
+  qtWrapperArgs =
+    let
+      binPath = lib.makeBinPath [ jre_headless ];
+    in
+    lib.optionals withJava [ "--prefix PATH : ${binPath}" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm555 -t $out/bin                              out/makemkv out/mmccextr out/mmgplsrv ../makemkv-bin-${version}/bin/amd64/makemkvcon
+    install -D     -t $out/lib                              out/lib{driveio,makemkv,mmbd}.so.*
+    install -D     -t $out/share/MakeMKV                    ../makemkv-bin-${version}/src/share/*
+    install -Dm444 -t $out/share/applications               ../makemkv-oss-${version}/makemkvgui/share/makemkv.desktop
+    install -Dm444 -t $out/share/icons/hicolor/16x16/apps   ../makemkv-oss-${version}/makemkvgui/share/icons/16x16/*
+    install -Dm444 -t $out/share/icons/hicolor/32x32/apps   ../makemkv-oss-${version}/makemkvgui/share/icons/32x32/*
+    install -Dm444 -t $out/share/icons/hicolor/64x64/apps   ../makemkv-oss-${version}/makemkvgui/share/icons/64x64/*
+    install -Dm444 -t $out/share/icons/hicolor/128x128/apps ../makemkv-oss-${version}/makemkvgui/share/icons/128x128/*
+    install -Dm444 -t $out/share/icons/hicolor/256x256/apps ../makemkv-oss-${version}/makemkvgui/share/icons/256x256/*
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    srcs = {
+      inherit src_bin src_oss;
+    };
+    updateScript = lib.getExe (writeShellApplication {
+      name = "update-makemkv";
+      runtimeInputs = [
+        common-updater-scripts
+        curl
+        rubyPackages.nokogiri
+      ];
+      text = ''
+        get_version() {
+          # shellcheck disable=SC2016
+          curl --fail --silent 'https://forum.makemkv.com/forum/viewtopic.php?f=3&t=224' \
+            | nokogiri -e 'puts $_.css("head title").first.text.match(/\bMakeMKV (\d+\.\d+\.\d+) /)[1]'
+        }
+        oldVersion=${lib.escapeShellArg version}
+        newVersion=$(get_version)
+        if [[ $oldVersion == "$newVersion" ]]; then
+          echo "$0: New version same as old version, nothing to do." >&2
+          exit
+        fi
+        update-source-version makemkv "$newVersion" --source-key=passthru.srcs.src_bin
+        update-source-version makemkv "$newVersion" --source-key=passthru.srcs.src_oss --ignore-same-version
+      '';
+    });
+  };
+
+  meta = with lib; {
+    description = "Convert blu-ray and dvd to mkv";
+    longDescription = ''
+      makemkv is a one-click QT application that transcodes an encrypted
+      blu-ray or DVD disc into a more portable set of mkv files, preserving
+      subtitles, chapter marks, all video and audio tracks.
+
+      Program is time-limited -- it will stop functioning after 60 days. You
+      can always download the latest version from makemkv.com that will reset the
+      expiration date.
+    '';
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = [
+      licenses.unfree
+      licenses.lgpl21
+    ];
+    homepage = "http://makemkv.com";
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ jchw ];
+  };
+}
diff --git a/pkgs/by-name/ma/makemkv/r13y.patch b/pkgs/by-name/ma/makemkv/r13y.patch
new file mode 100644
index 000000000000..fa980611997b
--- /dev/null
+++ b/pkgs/by-name/ma/makemkv/r13y.patch
@@ -0,0 +1,13 @@
+diff --git a/Makefile.in b/Makefile.in
+index 61c47fc..e08ffac 100644
+--- a/Makefile.in
++++ b/Makefile.in
+@@ -27,7 +27,7 @@ INSTALL=@INSTALL@
+ OBJCOPY=@OBJCOPY@
+ LD=@LD@
+ BUILDINFO_ARCH_NAME=$(shell $(GCC) -dumpmachine)
+-BUILDINFO_BUILD_DATE=$(shell date)
++BUILDINFO_BUILD_DATE=$(shell date -d @${SOURCE_DATE_EPOCH})
+ 
+ top_srcdir ?= .
+ INCF=-I$(top_srcdir)/
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 47439af7c11e..1b35f09b4e76 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4162,8 +4162,6 @@ with pkgs;
 
   matrix-sdk-crypto-nodejs = callPackage ../development/libraries/matrix-sdk-crypto-nodejs { };
 
-  makemkv = libsForQt5.callPackage ../applications/video/makemkv { };
-
   man = man-db;
 
   mangohud = callPackage ../tools/graphics/mangohud {
