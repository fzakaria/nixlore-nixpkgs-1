From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] calibre: fix darwin build
Date: Fri, 12 Jan 2024 19:07:28 +0000
Message-ID: <280559.patch.4d6c80e4d045@nixpkgs.nixlore.dev>
In-Reply-To: <280559@nixpkgs.nixlore.dev>
References: <280559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280559/commits/4d6c80e4d0454ccbd9dfbe97eeff35601040ae55
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../calibre/darwin-use-linux-layout.patch     | 25 +++++++++
 pkgs/applications/misc/calibre/default.nix    | 51 +++++++++++++++++--
 .../lift-build-platform-restrictions.patch    | 17 +++++++
 pkgs/top-level/all-packages.nix               |  1 +
 4 files changed, 89 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/applications/misc/calibre/darwin-use-linux-layout.patch
 create mode 100644 pkgs/applications/misc/calibre/lift-build-platform-restrictions.patch

diff --git a/pkgs/applications/misc/calibre/darwin-use-linux-layout.patch b/pkgs/applications/misc/calibre/darwin-use-linux-layout.patch
new file mode 100644
index 000000000000..74979b3ded0c
--- /dev/null
+++ b/pkgs/applications/misc/calibre/darwin-use-linux-layout.patch
@@ -0,0 +1,25 @@
+diff --git a/src/calibre/utils/ipc/launch.py b/src/calibre/utils/ipc/launch.py
+index 533bc7eba5..1d1cd632a6 100644
+--- a/src/calibre/utils/ipc/launch.py
++++ b/src/calibre/utils/ipc/launch.py
+@@ -83,20 +83,10 @@ class Worker:
+ 
+     @property
+     def executable(self):
+-        if ismacos and not hasattr(sys, 'running_from_setup'):
+-            return os.path.join(macos_headless_bundle_path(), self.exe_name)
+         return exe_path(self.exe_name)
+ 
+     @property
+     def gui_executable(self):
+-        if ismacos and not hasattr(sys, 'running_from_setup'):
+-            if self.job_name == 'ebook-viewer':
+-                return os.path.join(macos_viewer_bundle_path(), self.exe_name)
+-            if self.job_name == 'ebook-edit':
+-                return os.path.join(macos_edit_book_bundle_path(), self.exe_name)
+-
+-            return os.path.join(sys.executables_location, self.exe_name)
+-
+         return self.executable
+ 
+     @property
diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
index 7ada21ccb59e..8a91999357c5 100644
--- a/pkgs/applications/misc/calibre/default.nix
+++ b/pkgs/applications/misc/calibre/default.nix
@@ -1,7 +1,9 @@
 { lib
 , stdenv
 , fetchurl
+, buildEnv
 , cmake
+, darwin
 , fetchpatch
 , fontconfig
 , hunspell
@@ -25,11 +27,19 @@
 , speechd
 , sqlite
 , wrapQtAppsHook
+, xcbuild
 , xdg-utils
 , wrapGAppsHook
 , unrarSupport ? false
 }:
 
+let
+  sw = buildEnv {
+    name = "calibre-dependencies";
+    paths = [ hunspell libuchardet ];
+    extraOutputsToInstall = [ "dev" ];
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "calibre";
   version = "7.4.0";
@@ -51,8 +61,28 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://raw.githubusercontent.com/debian-calibre/calibre/debian/${finalAttrs.version}+ds-1/debian/patches/hardening/0007-Hardening-Qt-code.patch";
       hash = "sha256-a6yyG0RUsQJBBNxeJsTtQSBV2lxdzz1hnTob88O+SKg=";
     })
-  ]
-  ++ lib.optional (!unrarSupport) ./dont_build_unrar_plugin.patch;
+
+    # On Darwin, use the Linux-style file layout instead of creating a macOS app
+    # bundle.
+    #
+    # Here are the reasons:
+    #
+    # 1. To avoid bloating the closure size with bundled dependencies
+    # 2. To avoid esoteric dependencies like the macOS framework build of Python
+    # 3. For easier packaging. It would require non-trivial amount of effort to
+    #    try to untangle the build script for macOS app bundles from upstream's
+    #    unique build setup. It requires a macOS VM running on top of a Linux
+    #    environment.
+    #
+    # The build script includes a check to prevent us doing what we want because
+    # the two file layouts are incompatible with each other. So the following
+    # patches remove that restriction from the build script and also removes
+    # special handling for app bundles from the application code.
+    ./lift-build-platform-restrictions.patch
+    ./darwin-use-linux-layout.patch
+  ] ++ lib.optionals (!unrarSupport) [
+    ./dont_build_unrar_plugin.patch
+  ];
 
   prePatch = ''
     sed -i "s@\[tool.sip.project\]@[tool.sip.project]\nsip-include-dirs = [\"${python3Packages.pyqt6}/${python3Packages.python.sitePackages}/PyQt6/bindings\"]@g" \
@@ -72,6 +102,8 @@ stdenv.mkDerivation (finalAttrs: {
     removeReferencesTo
     wrapGAppsHook
     wrapQtAppsHook
+  ] ++ lib.optionals stdenv.isDarwin [
+    xcbuild # for plutils
   ];
 
   buildInputs = [
@@ -89,7 +121,6 @@ stdenv.mkDerivation (finalAttrs: {
     podofo
     poppler_utils
     qtbase
-    qtwayland
     sqlite
     xdg-utils
   ] ++ (
@@ -132,12 +163,22 @@ stdenv.mkDerivation (finalAttrs: {
       # does not support by simply omitting qtwebengine.
       pyqt6-webengine
     ] ++ lib.optional (unrarSupport) unrardll
+    ++ lib.optionals (!stdenv.isDarwin) [
+      qtwayland
+    ] ++ lib.optionals stdenv.isDarwin [
+      darwin.apple_sdk_11_0.frameworks.UserNotifications
+    ]
   );
 
   installPhase = ''
     runHook preInstall
 
     export HOME=$TMPDIR/fakehome
+  '' + lib.optionalString stdenv.isDarwin ''
+    # some dependencies have to be placed under ~/sw on Darwin
+    mkdir -p ~
+    ln -s ${sw} ~/sw
+  '' + ''
     export POPPLER_INC_DIR=${poppler_utils.dev}/include/poppler
     export POPPLER_LIB_DIR=${poppler_utils.out}/lib
     export MAGICK_INC=${imagemagick.dev}/include/ImageMagick
@@ -149,7 +190,8 @@ stdenv.mkDerivation (finalAttrs: {
     export XDG_DATA_HOME=$out/share
     export XDG_UTILS_INSTALL_MODE="user"
 
-    ${python3Packages.python.pythonOnBuildForHost.interpreter} setup.py install --root=$out \
+    ${python3Packages.python.pythonOnBuildForHost.interpreter} setup.py install \
+      --root=$out \
       --prefix=$out \
       --libdir=$out/lib \
       --staging-root=$out \
@@ -206,6 +248,5 @@ stdenv.mkDerivation (finalAttrs: {
               else lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ pSub ];
     platforms = lib.platforms.unix;
-    broken = stdenv.isDarwin;
   };
 })
diff --git a/pkgs/applications/misc/calibre/lift-build-platform-restrictions.patch b/pkgs/applications/misc/calibre/lift-build-platform-restrictions.patch
new file mode 100644
index 000000000000..7372b8bec698
--- /dev/null
+++ b/pkgs/applications/misc/calibre/lift-build-platform-restrictions.patch
@@ -0,0 +1,17 @@
+diff --git a/setup/install.py b/setup/install.py
+index 3691565309..cd5aa798b0 100644
+--- a/setup/install.py
++++ b/setup/install.py
+@@ -126,12 +126,6 @@ def consolidate_paths(self):
+             self.info('\tSHARE:', self.staging_sharedir)
+ 
+     def pre_sub_commands(self, opts):
+-        if not (islinux or isbsd or ishaiku):
+-            self.info('\nSetting up a source based development environment is only '
+-                    'supported on linux. On other platforms, see the User Manual'
+-                    ' for help with setting up a development environment.')
+-            raise SystemExit(1)
+-
+         if os.geteuid() == 0:
+             # We drop privileges for security, regaining them when installing
+             # files. Also ensures that any config files created as a side
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d294d980c23b..87a0ad88bf91 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30736,6 +30736,7 @@ with pkgs;
   calculix = callPackage ../applications/science/math/calculix { };
 
   calibre = qt6Packages.callPackage ../applications/misc/calibre {
+    stdenv = if stdenv.isDarwin then overrideSDK stdenv "11.0" else stdenv;
     podofo = podofo010;
   };
 
