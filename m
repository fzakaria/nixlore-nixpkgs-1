From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] freefilesync: migrate to by-name
Date: Wed, 10 Jan 2024 21:46:15 +0000
Message-ID: <280125.patch.1ca4318a42c8@nixpkgs.nixlore.dev>
In-Reply-To: <280125@nixpkgs.nixlore.dev>
References: <280125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280125/commits/1ca4318a42c87fe95e9b7226d574b8af393a3f72
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/freefilesync/default.nix       | 138 ------------------
 pkgs/by-name/fr/freefilesync/package.nix      | 138 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 138 insertions(+), 140 deletions(-)
 delete mode 100644 pkgs/applications/networking/freefilesync/default.nix
 create mode 100644 pkgs/by-name/fr/freefilesync/package.nix

diff --git a/pkgs/applications/networking/freefilesync/default.nix b/pkgs/applications/networking/freefilesync/default.nix
deleted file mode 100644
index 6458fc58dcdc..000000000000
--- a/pkgs/applications/networking/freefilesync/default.nix
+++ /dev/null
@@ -1,138 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, fetchpatch
-, fetchDebianPatch
-, copyDesktopItems
-, pkg-config
-, wrapGAppsHook
-, unzip
-, curl
-, glib
-, gtk3
-, libssh2
-, openssl
-, wxGTK32
-, makeDesktopItem
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "freefilesync";
-  version = "13.3";
-
-  src = fetchurl {
-    url = "https://freefilesync.org/download/FreeFileSync_${finalAttrs.version}_Source.zip";
-    # The URL only redirects to the file on the second attempt
-    postFetch = ''
-      rm -f $out
-      tryDownload "$url"
-    '';
-    hash = "sha256-mpCCecG1teBjIJqCzB3pGAQKT6t8bMKbK8KihMXOn3g=";
-  };
-
-  sourceRoot = ".";
-
-  # Patches from Debian
-  patches = [
-    # Disable loading of the missing Animal.dat
-    (fetchpatch {
-      url = "https://sources.debian.org/data/main/f/freefilesync/13.3-1/debian/patches/ffs_devuan.patch";
-      excludes = [ "FreeFileSync/Source/ffs_paths.cpp" ];
-      hash = "sha256-cW0Y9+ByQWGzMU4NFRSkW46KkxQB4jRZotHlCFniv5o=";
-    })
-    # Fix build with GTK 3
-    (fetchDebianPatch {
-      pname = "freefilesync";
-      version = "13.3";
-      debianRevision = "1";
-      patch = "ffs_devuan_gtk3.patch";
-      hash = "sha256-0n58Np4JI3hYK/CRBytkPHl9Jp4xK+IRjgUvoYti/f4=";
-    })
-    # Fix build with vanilla wxWidgets
-    (fetchDebianPatch {
-      pname = "freefilesync";
-      version = "13.3";
-      debianRevision = "1";
-      patch = "Disable_wxWidgets_uncaught_exception_handling.patch";
-      hash = "sha256-Fem7eDDKSqPFU/t12Jco8OmYC8FM9JgB4/QVy/ouvbI=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    copyDesktopItems
-    pkg-config
-    wrapGAppsHook
-    unzip
-  ];
-
-  buildInputs = [
-    curl
-    glib
-    gtk3
-    libssh2
-    openssl
-    wxGTK32
-  ];
-
-  env.NIX_CFLAGS_COMPILE = toString [
-    # Undef g_object_ref on GLib 2.56+
-    "-DGLIB_VERSION_MIN_REQUIRED=GLIB_VERSION_2_54"
-    "-DGLIB_VERSION_MAX_ALLOWED=GLIB_VERSION_2_54"
-    # Define libssh2 constants
-    "-DMAX_SFTP_READ_SIZE=30000"
-    "-DMAX_SFTP_OUTGOING_SIZE=30000"
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-
-    chmod +w FreeFileSync/Build
-    cd FreeFileSync/Source
-    make -j$NIX_BUILD_CORES
-    cd RealTimeSync
-    make -j$NIX_BUILD_CORES
-    cd ../../..
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out
-    cp -R FreeFileSync/Build/* $out
-    mv $out/{Bin,bin}
-
-    mkdir -p $out/share/pixmaps
-    unzip -j $out/Resources/Icons.zip '*Sync.png' -d $out/share/pixmaps
-
-    runHook postInstall
-  '';
-
-  desktopItems = [
-    (makeDesktopItem rec {
-      name = "FreeFileSync";
-      desktopName = name;
-      genericName = "Folder Comparison and Synchronization";
-      icon = name;
-      exec = name;
-      categories = [ "Utility" "FileTools" ];
-    })
-    (makeDesktopItem rec {
-      name = "RealTimeSync";
-      desktopName = name;
-      genericName = "Automated Synchronization";
-      icon = name;
-      exec = name;
-      categories = [ "Utility" "FileTools" ];
-    })
-  ];
-
-  meta = with lib; {
-    description = "Open Source File Synchronization & Backup Software";
-    homepage = "https://freefilesync.org";
-    license = [ licenses.gpl3Only licenses.openssl licenses.curl licenses.libssh2 ];
-    maintainers = with maintainers; [ wegank ];
-    platforms = platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/fr/freefilesync/package.nix b/pkgs/by-name/fr/freefilesync/package.nix
new file mode 100644
index 000000000000..6458fc58dcdc
--- /dev/null
+++ b/pkgs/by-name/fr/freefilesync/package.nix
@@ -0,0 +1,138 @@
+{ lib
+, stdenv
+, fetchurl
+, fetchpatch
+, fetchDebianPatch
+, copyDesktopItems
+, pkg-config
+, wrapGAppsHook
+, unzip
+, curl
+, glib
+, gtk3
+, libssh2
+, openssl
+, wxGTK32
+, makeDesktopItem
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "freefilesync";
+  version = "13.3";
+
+  src = fetchurl {
+    url = "https://freefilesync.org/download/FreeFileSync_${finalAttrs.version}_Source.zip";
+    # The URL only redirects to the file on the second attempt
+    postFetch = ''
+      rm -f $out
+      tryDownload "$url"
+    '';
+    hash = "sha256-mpCCecG1teBjIJqCzB3pGAQKT6t8bMKbK8KihMXOn3g=";
+  };
+
+  sourceRoot = ".";
+
+  # Patches from Debian
+  patches = [
+    # Disable loading of the missing Animal.dat
+    (fetchpatch {
+      url = "https://sources.debian.org/data/main/f/freefilesync/13.3-1/debian/patches/ffs_devuan.patch";
+      excludes = [ "FreeFileSync/Source/ffs_paths.cpp" ];
+      hash = "sha256-cW0Y9+ByQWGzMU4NFRSkW46KkxQB4jRZotHlCFniv5o=";
+    })
+    # Fix build with GTK 3
+    (fetchDebianPatch {
+      pname = "freefilesync";
+      version = "13.3";
+      debianRevision = "1";
+      patch = "ffs_devuan_gtk3.patch";
+      hash = "sha256-0n58Np4JI3hYK/CRBytkPHl9Jp4xK+IRjgUvoYti/f4=";
+    })
+    # Fix build with vanilla wxWidgets
+    (fetchDebianPatch {
+      pname = "freefilesync";
+      version = "13.3";
+      debianRevision = "1";
+      patch = "Disable_wxWidgets_uncaught_exception_handling.patch";
+      hash = "sha256-Fem7eDDKSqPFU/t12Jco8OmYC8FM9JgB4/QVy/ouvbI=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    pkg-config
+    wrapGAppsHook
+    unzip
+  ];
+
+  buildInputs = [
+    curl
+    glib
+    gtk3
+    libssh2
+    openssl
+    wxGTK32
+  ];
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    # Undef g_object_ref on GLib 2.56+
+    "-DGLIB_VERSION_MIN_REQUIRED=GLIB_VERSION_2_54"
+    "-DGLIB_VERSION_MAX_ALLOWED=GLIB_VERSION_2_54"
+    # Define libssh2 constants
+    "-DMAX_SFTP_READ_SIZE=30000"
+    "-DMAX_SFTP_OUTGOING_SIZE=30000"
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    chmod +w FreeFileSync/Build
+    cd FreeFileSync/Source
+    make -j$NIX_BUILD_CORES
+    cd RealTimeSync
+    make -j$NIX_BUILD_CORES
+    cd ../../..
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -R FreeFileSync/Build/* $out
+    mv $out/{Bin,bin}
+
+    mkdir -p $out/share/pixmaps
+    unzip -j $out/Resources/Icons.zip '*Sync.png' -d $out/share/pixmaps
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem rec {
+      name = "FreeFileSync";
+      desktopName = name;
+      genericName = "Folder Comparison and Synchronization";
+      icon = name;
+      exec = name;
+      categories = [ "Utility" "FileTools" ];
+    })
+    (makeDesktopItem rec {
+      name = "RealTimeSync";
+      desktopName = name;
+      genericName = "Automated Synchronization";
+      icon = name;
+      exec = name;
+      categories = [ "Utility" "FileTools" ];
+    })
+  ];
+
+  meta = with lib; {
+    description = "Open Source File Synchronization & Backup Software";
+    homepage = "https://freefilesync.org";
+    license = [ licenses.gpl3Only licenses.openssl licenses.curl licenses.libssh2 ];
+    maintainers = with maintainers; [ wegank ];
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20a9726b6882..2c9c2adc5f48 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31555,8 +31555,6 @@ with pkgs;
 
   freebayes = callPackage ../applications/science/biology/freebayes { };
 
-  freefilesync = callPackage ../applications/networking/freefilesync { };
-
   freewheeling = callPackage ../applications/audio/freewheeling { };
 
   fritzing = libsForQt5.callPackage ../applications/science/electronics/fritzing { };
