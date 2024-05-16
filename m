From: =?utf-8?q?Cl=C3=A9ment?= <clement2104.boillot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] sfml: fix pkg-config
Date: Thu, 16 May 2024 09:03:00 +0000
Message-ID: <312161.patch.2221cab9a3c5@nixpkgs.nixlore.dev>
In-Reply-To: <312161@nixpkgs.nixlore.dev>
References: <312161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312161/commits/2221cab9a3c50ebe41b77b6e40e35473e3ad42d3
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sf/sfml/CMakeLists.txt-pkgconfig.patch        | 14 ++++++++++++++
 pkgs/by-name/sf/sfml/package.nix                  | 15 ++++++++++++++-
 2 files changed, 28 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/sf/sfml/CMakeLists.txt-pkgconfig.patch

diff --git a/pkgs/by-name/sf/sfml/CMakeLists.txt-pkgconfig.patch b/pkgs/by-name/sf/sfml/CMakeLists.txt-pkgconfig.patch
new file mode 100644
index 000000000000..c8e36750419d
--- /dev/null
+++ b/pkgs/by-name/sf/sfml/CMakeLists.txt-pkgconfig.patch
@@ -0,0 +1,14 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index fc9a268e..512eb6a7 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -301,6 +301,9 @@ endif()
+ sfml_set_option(SFML_INSTALL_PKGCONFIG_FILES ${SFML_INSTALL_PKGCONFIG_DEFAULT} BOOL "TRUE to automatically install pkg-config files so other projects can find SFML")
+ 
+ if(SFML_INSTALL_PKGCONFIG_FILES)
++    file(RELATIVE_PATH SFML_RELATIVE_INSTALL_LIBDIR ${CMAKE_INSTALL_PREFIX} ${CMAKE_INSTALL_FULL_LIBDIR})
++    set(SFML_PKGCONFIG_DIR "/${SFML_RELATIVE_INSTALL_LIBDIR}/pkgconfig")
++
+     sfml_set_option(SFML_PKGCONFIG_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}/${SFML_PKGCONFIG_DIR}" PATH "Install directory for SFML's pkg-config .pc files")
+ 
+     foreach(sfml_module IN ITEMS all system window graphics audio network)
diff --git a/pkgs/by-name/sf/sfml/package.nix b/pkgs/by-name/sf/sfml/package.nix
index 24fd39a5b54e..38cd27fe151e 100644
--- a/pkgs/by-name/sf/sfml/package.nix
+++ b/pkgs/by-name/sf/sfml/package.nix
@@ -16,6 +16,7 @@
   xcbutilimage,
   darwin,
   libXcursor,
+  fetchpatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -62,7 +63,19 @@ stdenv.mkDerivation (finalAttrs: {
     "-DSFML_MISC_INSTALL_PREFIX=share/SFML"
     "-DSFML_BUILD_FRAMEWORKS=no"
     "-DSFML_USE_SYSTEM_DEPS=yes"
-    "-DSFML_PKGCONFIG_INSTALL_PREFIX=share/pkgconfig"
+  ];
+
+  patches = [
+    # Fix pkg-config
+    # See https://github.com/SFML/SFML/issues/2815
+    # Also, too much changes in CMakeLists.txt and changelog.md,
+    # so we patchin cmake ourself
+    (fetchpatch {
+      url = "https://patch-diff.githubusercontent.com/raw/SFML/SFML/pull/2835.patch";
+      hash = "sha256-kdOAXR9YPQllx64z9dgwCV+vy0cJvIsZZboZKFc4Q8Q=";
+      excludes = [ "changelog.md" "CMakeLists.txt" ];
+    })
+    ./CMakeLists.txt-pkgconfig.patch
   ];
 
   meta = {
