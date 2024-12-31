From: "Peter Kling" <1018801+pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6: don't treat absolute paths without known suffix as library
Date: Tue, 31 Dec 2024 11:23:58 +0000
Message-ID: <369629.patch.7dc58bfe8624@nixpkgs.nixlore.dev>
In-Reply-To: <369629@nixpkgs.nixlore.dev>
References: <369629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369629/commits/7dc58bfe8624bf37c971f624c45e5a8943bbdafa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream issue: https://codereview.qt-project.org/c/qt/qtbase/+/613683

(cherry picked from commit 55b3d70162ee0644a8ea635984cf2801ddcd9ca6)
---
 .../libraries/qt-6/modules/qtbase/default.nix      |  5 +++++
 ...reat-abspaths-without-suffix-as-libraries.patch | 14 ++++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtbase/dont-treat-abspaths-without-suffix-as-libraries.patch

diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
index 3463ff0555ef..f3fa1b53f889 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -229,6 +229,11 @@ stdenv.mkDerivation rec {
     ./qmlimportscanner-import-path.patch
     # don't pass qtbase's QML directory to qmlimportscanner if it's empty
     ./skip-missing-qml-directory.patch
+
+    # Qt treats linker flags without known suffix as libraries since 6.7.2 (see qt/qtbase commit ea0f00d).
+    # Don't do this for absolute paths (like `/nix/store/…/QtMultimedia.framework/Versions/A/QtMultimedia`).
+    # Upcoming upstream fix: https://codereview.qt-project.org/c/qt/qtbase/+/613683.
+    ./dont-treat-abspaths-without-suffix-as-libraries.patch
   ];
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/dont-treat-abspaths-without-suffix-as-libraries.patch b/pkgs/development/libraries/qt-6/modules/qtbase/dont-treat-abspaths-without-suffix-as-libraries.patch
new file mode 100644
index 000000000000..b9ee09780878
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/dont-treat-abspaths-without-suffix-as-libraries.patch
@@ -0,0 +1,14 @@
+diff --git a/cmake/QtGenerateLibHelpers.cmake b/cmake/QtGenerateLibHelpers.cmake
+index 96675267d2..c9d4a69497 100644
+--- a/cmake/QtGenerateLibHelpers.cmake
++++ b/cmake/QtGenerateLibHelpers.cmake
+@@ -10,7 +10,7 @@ function(qt_get_library_name_without_prefix_and_suffix out_var file_path)
+     if(NOT file_path MATCHES "^-") # not a linker flag
+         get_filename_component(basename "${file_path}" NAME_WE)
+         get_filename_component(ext "${file_path}" EXT)
+-        if(NOT ext) # seems like a library name without prefix and suffix
++        if(NOT ext AND NOT IS_ABSOLUTE "${file_path}")
+             # seems like a library name without prefix and suffix
+             set(${out_var} "${file_path}" PARENT_SCOPE)
+             return()
+         endif()
