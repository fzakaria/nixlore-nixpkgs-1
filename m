From: "Peter H. Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kphotoalbum: 5.11.0 -> 6.0.1
Date: Wed, 08 Jan 2025 13:44:13 +0000
Message-ID: <372141.patch.7486cb92ba47@nixpkgs.nixlore.dev>
In-Reply-To: <372141@nixpkgs.nixlore.dev>
References: <372141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372141/commits/7486cb92ba472d85b0761c7a5b5736e3e9ce00c2
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/kphotoalbum/default.nix          | 72 -------------------
 pkgs/by-name/kp/kphotoalbum/package.nix       | 57 +++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 57 insertions(+), 74 deletions(-)
 delete mode 100644 pkgs/applications/graphics/kphotoalbum/default.nix
 create mode 100644 pkgs/by-name/kp/kphotoalbum/package.nix

diff --git a/pkgs/applications/graphics/kphotoalbum/default.nix b/pkgs/applications/graphics/kphotoalbum/default.nix
deleted file mode 100644
index 6af9d69f5574..000000000000
--- a/pkgs/applications/graphics/kphotoalbum/default.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  mkDerivation,
-  fetchpatch,
-  fetchurl,
-  lib,
-  extra-cmake-modules,
-  kdoctools,
-  wrapGAppsHook3,
-  exiv2,
-  ffmpeg,
-  libkdcraw,
-  phonon,
-  libvlc,
-  kconfig,
-  kiconthemes,
-  kio,
-  kinit,
-  kpurpose,
-}:
-
-mkDerivation rec {
-  pname = "kphotoalbum";
-  version = "5.11.0";
-
-  src = fetchurl {
-    url = "mirror://kde/stable/${pname}/${version}/${pname}-${version}.tar.xz";
-    hash = "sha256-NWtOIHJXtc8PlltYbbp2YwDf/3QI3MdHNDX7WVQMig4=";
-  };
-
-  # Fix build against exiv2 0.28.1
-  patches = [
-    (fetchpatch {
-      url = "https://invent.kde.org/graphics/kphotoalbum/-/commit/1ceb1ae37f3f95aa290b0846969af4b26f616760.patch";
-      hash = "sha256-SfBJHyJZcysvemc/F09GPczBjcofxGomgjJ814PSU+c=";
-    })
-  ];
-
-  # not sure if we really need phonon when we have vlc, but on KDE it's bound to
-  # be on the system anyway, so there is no real harm including it
-  buildInputs = [
-    exiv2
-    phonon
-    libvlc
-  ];
-
-  nativeBuildInputs = [
-    extra-cmake-modules
-    kdoctools
-    wrapGAppsHook3
-  ];
-
-  propagatedBuildInputs = [
-    kconfig
-    kiconthemes
-    kio
-    kinit
-    kpurpose
-    libkdcraw
-  ];
-
-  qtWrapperArgs = [
-    "--prefix PATH : ${lib.makeBinPath [ ffmpeg ]}"
-  ];
-
-  meta = with lib; {
-    description = "Efficient image organization and indexing";
-    homepage = "https://www.kphotoalbum.org/";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ peterhoeg ];
-    inherit (kconfig.meta) platforms;
-  };
-}
diff --git a/pkgs/by-name/kp/kphotoalbum/package.nix b/pkgs/by-name/kp/kphotoalbum/package.nix
new file mode 100644
index 000000000000..41792f04b475
--- /dev/null
+++ b/pkgs/by-name/kp/kphotoalbum/package.nix
@@ -0,0 +1,57 @@
+{
+  stdenv,
+  fetchurl,
+  lib,
+  extra-cmake-modules,
+  exiv2,
+  ffmpeg,
+  libvlc,
+  kdePackages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kphotoalbum";
+  version = "6.0.1";
+
+  src = fetchurl {
+    url = "mirror://kde/stable/kphotoalbum/${finalAttrs.version}/kphotoalbum-${finalAttrs.version}.tar.xz";
+    hash = "sha256-LLsQ66wKDg77nZUIxjcfzvC3AwLOtojuuDgkJm2dsww=";
+  };
+
+  env.LANG = "C.UTF-8";
+
+  buildInputs = [
+    kdePackages.qtbase
+    exiv2
+    libvlc
+  ];
+
+  nativeBuildInputs = [
+    extra-cmake-modules
+    kdePackages.wrapQtAppsHook
+  ];
+
+  # not sure if we really need phonon when we have vlc, but on KDE it's bound to
+  # be on the system anyway, so there is no real harm including it
+  propagatedBuildInputs = with kdePackages; [
+    kconfig
+    kiconthemes
+    kio
+    kxmlgui
+    phonon
+    purpose
+    libkdcraw
+  ];
+
+  qtWrapperArgs = [
+    "--prefix PATH : ${lib.makeBinPath [ ffmpeg ]}"
+  ];
+
+  meta = with lib; {
+    description = "Efficient image organization and indexing";
+    homepage = "https://www.kphotoalbum.org/";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ peterhoeg ];
+    inherit (kdePackages.kconfig.meta) platforms;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6673f2f0f2df..6dc5d8e4d1fd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3917,8 +3917,6 @@ with pkgs;
 
   kio-fuse = libsForQt5.callPackage ../tools/filesystems/kio-fuse { };
 
-  kphotoalbum = libsForQt5.callPackage ../applications/graphics/kphotoalbum { };
-
   krename = libsForQt5.callPackage ../applications/misc/krename { };
 
   krunner-pass = libsForQt5.callPackage ../tools/security/krunner-pass { };
