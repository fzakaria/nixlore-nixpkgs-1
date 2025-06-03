From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krename: switch to podofo 0.10, adopt, refactor
Date: Tue, 03 Jun 2025 01:11:59 +0000
Message-ID: <413435.patch.2c427afa71c0@nixpkgs.nixlore.dev>
In-Reply-To: <413435@nixpkgs.nixlore.dev>
References: <413435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413435/commits/2c427afa71c030ff817f3c8a1d43e7d04a49d272
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changes:
- adopt
- podofo 0.9 -> 0.10
- switch to explicit qt5 lib
- remove `with lib;`
- migrate to pkgs/by-name
- switch to finalAttrs
- switch to stdenv.mkDerivation from mkDerivation
- remove pname from src url
---
 pkgs/applications/misc/krename/default.nix | 68 ----------------------
 pkgs/by-name/kr/krename/package.nix        | 67 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 67 insertions(+), 70 deletions(-)
 delete mode 100644 pkgs/applications/misc/krename/default.nix
 create mode 100644 pkgs/by-name/kr/krename/package.nix

diff --git a/pkgs/applications/misc/krename/default.nix b/pkgs/applications/misc/krename/default.nix
deleted file mode 100644
index fd385e7eddfe..000000000000
--- a/pkgs/applications/misc/krename/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  mkDerivation,
-  fetchurl,
-  fetchpatch,
-  lib,
-  extra-cmake-modules,
-  kdoctools,
-  wrapGAppsHook3,
-  kconfig,
-  kinit,
-  kjsembed,
-  taglib,
-  exiv2,
-  podofo_0_9,
-  kcrash,
-}:
-
-let
-  pname = "krename";
-  version = "5.0.2";
-
-in
-mkDerivation rec {
-  name = "${pname}-${version}";
-
-  src = fetchurl {
-    url = "mirror://kde/stable/${pname}/${version}/src/${name}.tar.xz";
-    sha256 = "sha256-sjxgp93Z9ttN1/VaxV/MqKVY+miq+PpcuJ4er2kvI+0=";
-  };
-
-  patches = [
-    (fetchpatch {
-      name = "fix-build-with-exiv2-0.28.patch";
-      url = "https://invent.kde.org/utilities/krename/-/commit/e7dd767a9a1068ee1fe1502c4d619b57d3b12add.patch";
-      hash = "sha256-JpLVbegRHJbXi/Z99nZt9kgNTetBi+L9GfKv5s3LAZw=";
-    })
-  ];
-
-  buildInputs = [
-    taglib
-    exiv2
-    podofo_0_9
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
-    kcrash
-    kinit
-    kjsembed
-  ];
-
-  NIX_LDFLAGS = "-ltag";
-
-  meta = with lib; {
-    description = "Powerful batch renamer for KDE";
-    mainProgram = "krename";
-    homepage = "https://kde.org/applications/utilities/krename/";
-    license = licenses.gpl2;
-    maintainers = with maintainers; [ peterhoeg ];
-    inherit (kconfig.meta) platforms;
-  };
-}
diff --git a/pkgs/by-name/kr/krename/package.nix b/pkgs/by-name/kr/krename/package.nix
new file mode 100644
index 000000000000..537ef41d7c17
--- /dev/null
+++ b/pkgs/by-name/kr/krename/package.nix
@@ -0,0 +1,67 @@
+{
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  lib,
+  extra-cmake-modules,
+  libsForQt5,
+  taglib,
+  exiv2,
+  podofo_0_10,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "krename";
+  version = "5.0.2";
+
+  src = fetchurl {
+    url = "mirror://kde/stable/krename/${finalAttrs.version}/src/krename-${finalAttrs.version}.tar.xz";
+    sha256 = "sha256-sjxgp93Z9ttN1/VaxV/MqKVY+miq+PpcuJ4er2kvI+0=";
+  };
+
+  patches = [
+    (fetchpatch {
+      name = "fix-build-with-exiv2-0.28.patch";
+      url = "https://invent.kde.org/utilities/krename/-/commit/e7dd767a9a1068ee1fe1502c4d619b57d3b12add.patch";
+      hash = "sha256-JpLVbegRHJbXi/Z99nZt9kgNTetBi+L9GfKv5s3LAZw=";
+    })
+    (fetchpatch {
+      name = "add-support-for-podofo-0.10.patch";
+      url = "https://invent.kde.org/utilities/krename/-/commit/056d614dc2166cd25749caf264b1b4d9d348f4d4.patch";
+      hash = "sha256-OYjd1QJWIdWBWVlYzmcn7DTpeoToZKjVfVQpFNZX02E=";
+    })
+  ];
+
+  buildInputs = [
+    taglib
+    exiv2
+    podofo_0_10
+  ];
+
+  nativeBuildInputs = [
+    extra-cmake-modules
+    libsForQt5.kdoctools
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  propagatedBuildInputs = with libsForQt5; [
+    kconfig
+    kcrash
+    qtbase
+    kjsembed
+    kio
+  ];
+
+  NIX_LDFLAGS = "-ltag";
+
+  meta = {
+    description = "Powerful batch renamer for KDE";
+    mainProgram = "krename";
+    homepage = "https://kde.org/applications/utilities/krename/";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [
+      peterhoeg
+      kuflierl
+    ];
+    inherit (libsForQt5.kconfig.meta) platforms;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 09a5540fec3f..ec82f85f8a8e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3459,8 +3459,6 @@ with pkgs;
 
   kio-fuse = libsForQt5.callPackage ../tools/filesystems/kio-fuse { };
 
-  krename = libsForQt5.callPackage ../applications/misc/krename { };
-
   krunner-pass = libsForQt5.callPackage ../tools/security/krunner-pass { };
 
   krunner-translator = libsForQt5.callPackage ../tools/misc/krunner-translator { };
