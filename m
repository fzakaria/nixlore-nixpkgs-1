From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nomacs: migrate to by-name
Date: Sat, 02 Mar 2024 15:12:41 +0000
Message-ID: <292808.patch.569976027846@nixpkgs.nixlore.dev>
In-Reply-To: <292808@nixpkgs.nixlore.dev>
References: <292808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292808/commits/569976027846b7646e1a2cc71e82faab24ca697a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/nomacs/default.nix | 90 -------------------
 pkgs/by-name/no/nomacs/package.nix            | 90 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 90 insertions(+), 92 deletions(-)
 delete mode 100644 pkgs/applications/graphics/nomacs/default.nix
 create mode 100644 pkgs/by-name/no/nomacs/package.nix

diff --git a/pkgs/applications/graphics/nomacs/default.nix b/pkgs/applications/graphics/nomacs/default.nix
deleted file mode 100644
index 5f4ee57ed94f..000000000000
--- a/pkgs/applications/graphics/nomacs/default.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{ lib
-, cmake
-, exiv2
-, fetchFromGitHub
-, libraw
-, libsForQt5
-, libtiff
-, opencv4
-, pkg-config
-, stdenv
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "nomacs";
-  version = "3.17.2295";
-
-  src = fetchFromGitHub {
-    owner = "nomacs";
-    repo = "nomacs";
-    rev = finalAttrs.version;
-    fetchSubmodules = false; # We'll use our own
-    hash = "sha256-jHr7J0X1v2n/ZK0y3b/XPDISk7e08VWS6nicJU4fKKY=";
-  };
-
-  # Because some unknown reason split outputs is breaking on Darwin
-  outputs = if stdenv.isDarwin
-            then [ "out" ]
-            else [ "out" "man" ];
-
-  sourceRoot = "${finalAttrs.src.name}/ImageLounge";
-
-  nativeBuildInputs = [
-    cmake
-    libsForQt5.wrapQtAppsHook
-    pkg-config
-  ];
-
-  buildInputs = [
-    exiv2
-    libraw
-    libtiff
-    opencv4
-  ] ++ (with libsForQt5; [
-    qtbase
-    qtimageformats
-    qtsvg
-    qttools
-    quazip
-  ]);
-
-  cmakeFlags = [
-    (lib.cmakeBool "ENABLE_OPENCV" true)
-    (lib.cmakeBool "ENABLE_QUAZIP" true)
-    (lib.cmakeBool "ENABLE_RAW" true)
-    (lib.cmakeBool "ENABLE_TIFF" true)
-    (lib.cmakeBool "ENABLE_TRANSLATIONS" true)
-    (lib.cmakeBool "USE_SYSTEM_QUAZIP" true)
-  ];
-
-  postInstall = lib.optionalString stdenv.isDarwin ''
-    mkdir -p $out/lib
-    mv $out/libnomacsCore.dylib $out/lib/libnomacsCore.dylib
-  '';
-
-  meta = {
-    homepage = "https://nomacs.org";
-    description = "Qt-based image viewer";
-    longDescription = ''
-      nomacs is a free, open source image viewer, which supports multiple
-      platforms. You can use it for viewing all common image formats including
-      RAW and psd images.
-
-      nomacs features semi-transparent widgets that display additional
-      information such as thumbnails, metadata or histogram. It is able to
-      browse images in zip or MS Office files which can be extracted to a
-      directory. Metadata stored with the image can be displayed and you can add
-      notes to images. A thumbnail preview of the current folder is included as
-      well as a file explorer panel which allows switching between
-      folders. Within a directory you can apply a file filter, so that only
-      images are displayed whose filenames have a certain string or match a
-      regular expression. Activating the cache allows for instantly switching
-      between images.
-    '';
-    changelog = "https://github.com/nomacs/nomacs/releases/tag/${finalAttrs.src.rev}";
-    license = with lib.licenses; [ gpl3Plus ];
-    mainProgram = "nomacs";
-    maintainers = with lib.maintainers; [ AndersonTorres mindavi ];
-    inherit (libsForQt5.qtbase.meta) platforms;
-  };
-})
diff --git a/pkgs/by-name/no/nomacs/package.nix b/pkgs/by-name/no/nomacs/package.nix
new file mode 100644
index 000000000000..5f4ee57ed94f
--- /dev/null
+++ b/pkgs/by-name/no/nomacs/package.nix
@@ -0,0 +1,90 @@
+{ lib
+, cmake
+, exiv2
+, fetchFromGitHub
+, libraw
+, libsForQt5
+, libtiff
+, opencv4
+, pkg-config
+, stdenv
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nomacs";
+  version = "3.17.2295";
+
+  src = fetchFromGitHub {
+    owner = "nomacs";
+    repo = "nomacs";
+    rev = finalAttrs.version;
+    fetchSubmodules = false; # We'll use our own
+    hash = "sha256-jHr7J0X1v2n/ZK0y3b/XPDISk7e08VWS6nicJU4fKKY=";
+  };
+
+  # Because some unknown reason split outputs is breaking on Darwin
+  outputs = if stdenv.isDarwin
+            then [ "out" ]
+            else [ "out" "man" ];
+
+  sourceRoot = "${finalAttrs.src.name}/ImageLounge";
+
+  nativeBuildInputs = [
+    cmake
+    libsForQt5.wrapQtAppsHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    exiv2
+    libraw
+    libtiff
+    opencv4
+  ] ++ (with libsForQt5; [
+    qtbase
+    qtimageformats
+    qtsvg
+    qttools
+    quazip
+  ]);
+
+  cmakeFlags = [
+    (lib.cmakeBool "ENABLE_OPENCV" true)
+    (lib.cmakeBool "ENABLE_QUAZIP" true)
+    (lib.cmakeBool "ENABLE_RAW" true)
+    (lib.cmakeBool "ENABLE_TIFF" true)
+    (lib.cmakeBool "ENABLE_TRANSLATIONS" true)
+    (lib.cmakeBool "USE_SYSTEM_QUAZIP" true)
+  ];
+
+  postInstall = lib.optionalString stdenv.isDarwin ''
+    mkdir -p $out/lib
+    mv $out/libnomacsCore.dylib $out/lib/libnomacsCore.dylib
+  '';
+
+  meta = {
+    homepage = "https://nomacs.org";
+    description = "Qt-based image viewer";
+    longDescription = ''
+      nomacs is a free, open source image viewer, which supports multiple
+      platforms. You can use it for viewing all common image formats including
+      RAW and psd images.
+
+      nomacs features semi-transparent widgets that display additional
+      information such as thumbnails, metadata or histogram. It is able to
+      browse images in zip or MS Office files which can be extracted to a
+      directory. Metadata stored with the image can be displayed and you can add
+      notes to images. A thumbnail preview of the current folder is included as
+      well as a file explorer panel which allows switching between
+      folders. Within a directory you can apply a file filter, so that only
+      images are displayed whose filenames have a certain string or match a
+      regular expression. Activating the cache allows for instantly switching
+      between images.
+    '';
+    changelog = "https://github.com/nomacs/nomacs/releases/tag/${finalAttrs.src.rev}";
+    license = with lib.licenses; [ gpl3Plus ];
+    mainProgram = "nomacs";
+    maintainers = with lib.maintainers; [ AndersonTorres mindavi ];
+    inherit (libsForQt5.qtbase.meta) platforms;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e87df243aa04..20c543923f46 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33967,8 +33967,6 @@ with pkgs;
 
   nheko = libsForQt5.callPackage ../applications/networking/instant-messengers/nheko { };
 
-  nomacs = callPackage ../applications/graphics/nomacs { };
-
   notepad-next = libsForQt5.callPackage ../applications/editors/notepad-next { };
 
   notepadqq = libsForQt5.callPackage ../applications/editors/notepadqq { };
