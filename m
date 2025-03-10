From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] treewide: Rename `addToSearchPath*` to `appendToSearchPath`
Date: Mon, 10 Mar 2025 18:02:37 +0000
Message-ID: <388767.patch.61b0b181f8d3@nixpkgs.nixlore.dev>
In-Reply-To: <388767@nixpkgs.nixlore.dev>
References: <388767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388767/commits/61b0b181f8d306ff040c464119d31832501cfb98
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following commit will add a way to prepend, so this makes the
choice explicit.

Co-authored-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../scripts/weechat-matrix/default.nix        |  2 +-
 .../applications/science/math/R/setup-hook.sh |  2 +-
 .../version-management/mercurial/default.nix  |  2 +-
 .../bintools-wrapper/setup-hook.sh            |  6 ++--
 pkgs/build-support/cc-wrapper/default.nix     |  6 ++--
 pkgs/build-support/cc-wrapper/setup-hook.sh   |  6 ++--
 .../hooks/dart-fixup-hook.sh                  |  2 +-
 .../pkg-config-wrapper/setup-hook.sh          |  4 +--
 .../setup-hooks/setup-debug-info-dirs.sh      |  2 +-
 .../build-support/setup-hooks/win-dll-link.sh |  6 ++--
 .../bu/budgie-control-center/package.nix      |  2 +-
 pkgs/by-name/ch/chez-racket/setup-hook.sh     |  2 +-
 pkgs/by-name/ch/chez/setup-hook.sh            |  2 +-
 pkgs/by-name/cm/cmake/setup-hook.sh           | 12 ++++----
 pkgs/by-name/fw/fwupd/package.nix             |  2 +-
 pkgs/by-name/gl/glib/setup-hook.sh            |  4 +--
 .../gn/gnome-control-center/package.nix       |  2 +-
 pkgs/by-name/gn/gnustep-make/setup-hook.sh    | 24 +++++++--------
 pkgs/by-name/gp/gparted/package.nix           |  2 +-
 pkgs/by-name/gr/grilo/setup-hook.sh           |  2 +-
 pkgs/by-name/ha/hare/setup-hook.sh            |  4 +--
 .../hi/hicolor-icon-theme/setup-hook.sh       |  2 +-
 pkgs/by-name/li/librep/setup-hook.sh          |  2 +-
 pkgs/by-name/ob/obex_data_server/package.nix  |  2 +-
 .../pa/patchPpdFilesHook/patch-ppd-hook.sh    | 10 +++----
 pkgs/by-name/ro/root/setup-hook.sh            |  2 +-
 pkgs/by-name/ro/root5/setup-hook.sh           |  2 +-
 pkgs/by-name/se/seahorse/package.nix          |  2 +-
 pkgs/by-name/vk/vkdevicechooser/package.nix   |  2 +-
 .../vu/vulkan-extension-layer/package.nix     |  2 +-
 .../wrapGNUstepAppsHook.sh                    | 24 +++++++--------
 .../gprbuild/gpr-project-path-hook.sh         |  2 +-
 .../beam-modules/build-erlang-mk.nix          |  2 +-
 pkgs/development/beam-modules/build-mix.nix   |  2 +-
 .../development/beam-modules/build-rebar3.nix |  2 +-
 pkgs/development/beam-modules/hex/default.nix |  2 +-
 .../beam-modules/webdriver/default.nix        |  2 +-
 .../compilers/chicken/4/setup-hook.sh         |  2 +-
 .../compilers/chicken/5/setup-hook.sh         |  4 +--
 pkgs/development/compilers/dotnet/vmr.nix     |  2 +-
 .../development/compilers/flutter/wrapper.nix |  2 +-
 pkgs/development/compilers/haxe/setup-hook.sh |  2 +-
 pkgs/development/compilers/vala/setup-hook.sh |  2 +-
 .../development/compilers/yosys/setup-hook.sh |  2 +-
 .../setup-hooks/setup-cuda-hook.sh            |  4 +--
 .../interpreters/emilua/setup-hook.sh         |  2 +-
 .../interpreters/guile/setup-hook-1.8.sh      |  2 +-
 .../interpreters/guile/setup-hook-2.0.sh      | 12 ++++----
 .../interpreters/guile/setup-hook-2.2.sh      | 12 ++++----
 .../interpreters/guile/setup-hook-3.0.sh      | 18 +++++------
 .../interpreters/jruby/default.nix            |  2 +-
 pkgs/development/interpreters/lua-5/utils.sh  |  2 +-
 pkgs/development/interpreters/octave/wrap.sh  |  8 ++---
 .../interpreters/perl/setup-hook-cross.sh     |  6 ++--
 .../interpreters/perl/setup-hook.sh           |  2 +-
 .../interpreters/python/setup-hook.sh         |  2 +-
 pkgs/development/interpreters/python/wrap.sh  |  8 ++---
 .../interpreters/racket/default.nix           |  2 +-
 .../development/interpreters/ruby/default.nix |  8 ++---
 .../libraries/gettext/gettext-setup-hook.sh   |  2 +-
 .../gobject-introspection/setup-hook.sh       |  6 ++--
 .../libraries/gstreamer/core/setup-hook.sh    |  2 +-
 .../extra-cmake-modules/setup-hook.sh         |  4 +--
 .../libraries/malcontent/default.nix          |  2 +-
 .../libraries/physics/lhapdf/pdfset-hook.sh   |  2 +-
 .../libraries/qt-6/hooks/qtbase-setup-hook.sh |  2 +-
 pkgs/development/lisp-modules/setup-hook.sh   |  8 ++---
 .../ocaml-modules/eliom/setup-hook.sh         |  2 +-
 .../python-modules/gpuctypes/default.nix      |  2 +-
 .../ruby-modules/gem/gem-post-build.rb        |  4 +--
 .../ruby-modules/gem/nix-bundle-install.rb    |  2 +-
 .../tools/misc/automake/setup-hook.sh         |  2 +-
 pkgs/development/web/nodejs/setup-hook.sh     |  2 +-
 .../extra-cmake-modules/ecm-hook.sh           |  4 +--
 pkgs/stdenv/generic/setup.sh                  | 30 +++++++++++--------
 .../package-management/akku/setup-hook.sh     |  2 +-
 76 files changed, 173 insertions(+), 169 deletions(-)

diff --git a/pkgs/applications/networking/irc/weechat/scripts/weechat-matrix/default.nix b/pkgs/applications/networking/irc/weechat/scripts/weechat-matrix/default.nix
index 0a9765549b63..547e82c0294c 100644
--- a/pkgs/applications/networking/irc/weechat/scripts/weechat-matrix/default.nix
+++ b/pkgs/applications/networking/irc/weechat/scripts/weechat-matrix/default.nix
@@ -92,7 +92,7 @@ buildPythonPackage {
 
   dontPatchShebangs = true;
   postFixup = ''
-    addToSearchPath program_PYTHONPATH $out/${python.sitePackages}
+    appendToSearchPath program_PYTHONPATH $out/${python.sitePackages}
     patchPythonScript $out/share/matrix.py
     substituteInPlace $out/${python.sitePackages}/matrix/server.py --replace-fail \"matrix_sso_helper\" \"$out/bin/matrix_sso_helper\"
     substituteInPlace $out/${python.sitePackages}/matrix/uploads.py --replace-fail \"matrix_upload\" \"$out/bin/matrix_upload\"
diff --git a/pkgs/applications/science/math/R/setup-hook.sh b/pkgs/applications/science/math/R/setup-hook.sh
index 6951e2a4b61b..d0d2299ba33c 100644
--- a/pkgs/applications/science/math/R/setup-hook.sh
+++ b/pkgs/applications/science/math/R/setup-hook.sh
@@ -1,6 +1,6 @@
 addRLibPath () {
     if [[ -d "$1/library" ]]; then
-        addToSearchPath R_LIBS_SITE "$1/library"
+        appendToSearchPath R_LIBS_SITE "$1/library"
     fi
 }
 
diff --git a/pkgs/applications/version-management/mercurial/default.nix b/pkgs/applications/version-management/mercurial/default.nix
index b01036d2292e..239da484cdc6 100644
--- a/pkgs/applications/version-management/mercurial/default.nix
+++ b/pkgs/applications/version-management/mercurial/default.nix
@@ -190,7 +190,7 @@ let
         meta.broken = !stdenv.hostPlatform.isLinux || stdenv.buildPlatform != stdenv.hostPlatform;
       }
       ''
-        addToSearchPathWithCustomDelimiter : PYTHONPATH "${mercurial}/${python.sitePackages}"
+        appendToSearchPathWithCustomDelimiter : PYTHONPATH "${mercurial}/${python.sitePackages}"
 
         unpackPhase
         cd "$sourceRoot"
diff --git a/pkgs/build-support/bintools-wrapper/setup-hook.sh b/pkgs/build-support/bintools-wrapper/setup-hook.sh
index c146cbea80e4..d0c9dfcca579 100644
--- a/pkgs/build-support/bintools-wrapper/setup-hook.sh
+++ b/pkgs/build-support/bintools-wrapper/setup-hook.sh
@@ -37,17 +37,17 @@ addEnvHooks "$targetOffset" bintoolsWrapper_addLDVars
 
 # shellcheck disable=SC2157
 if [ -n "@bintools_bin@" ]; then
-    addToSearchPath _PATH @bintools_bin@/bin
+    appendToSearchPath _PATH @bintools_bin@/bin
 fi
 
 # shellcheck disable=SC2157
 if [ -n "@libc_bin@" ]; then
-    addToSearchPath _PATH @libc_bin@/bin
+    appendToSearchPath _PATH @libc_bin@/bin
 fi
 
 # shellcheck disable=SC2157
 if [ -n "@coreutils_bin@" ]; then
-    addToSearchPath _PATH @coreutils_bin@/bin
+    appendToSearchPath _PATH @coreutils_bin@/bin
 fi
 
 # Export tool environment variables so various build systems use the right ones.
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index eadcd5bf0bcc..57bf4b6b76ed 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -471,9 +471,9 @@ stdenvNoCC.mkDerivation {
       name = "win-dll-hook.sh";
       dontUnpack = true;
       installPhase = ''
-        echo addToSearchPath "LINK_DLL_FOLDERS" "${cc_solib}/lib" > $out
-        echo addToSearchPath "LINK_DLL_FOLDERS" "${cc_solib}/lib64" >> $out
-        echo addToSearchPath "LINK_DLL_FOLDERS" "${cc_solib}/lib32" >> $out
+        echo appendToSearchPath "LINK_DLL_FOLDERS" "${cc_solib}/lib" > $out
+        echo appendToSearchPath "LINK_DLL_FOLDERS" "${cc_solib}/lib64" >> $out
+        echo appendToSearchPath "LINK_DLL_FOLDERS" "${cc_solib}/lib32" >> $out
       '';
     });
 
diff --git a/pkgs/build-support/cc-wrapper/setup-hook.sh b/pkgs/build-support/cc-wrapper/setup-hook.sh
index 33a2b62a49b0..31b5649608c1 100644
--- a/pkgs/build-support/cc-wrapper/setup-hook.sh
+++ b/pkgs/build-support/cc-wrapper/setup-hook.sh
@@ -90,17 +90,17 @@ addEnvHooks "$targetOffset" ccWrapper_addCVars
 
 # shellcheck disable=SC2157
 if [ -n "@cc@" ]; then
-    addToSearchPath _PATH @cc@/bin
+    appendToSearchPath _PATH @cc@/bin
 fi
 
 # shellcheck disable=SC2157
 if [ -n "@libc_bin@" ]; then
-    addToSearchPath _PATH @libc_bin@/bin
+    appendToSearchPath _PATH @libc_bin@/bin
 fi
 
 # shellcheck disable=SC2157
 if [ -n "@coreutils_bin@" ]; then
-    addToSearchPath _PATH @coreutils_bin@/bin
+    appendToSearchPath _PATH @coreutils_bin@/bin
 fi
 
 # Export tool environment variables so various build systems use the right ones.
diff --git a/pkgs/build-support/dart/build-dart-application/hooks/dart-fixup-hook.sh b/pkgs/build-support/dart/build-dart-application/hooks/dart-fixup-hook.sh
index 60bd74871c92..1a8957483660 100644
--- a/pkgs/build-support/dart/build-dart-application/hooks/dart-fixup-hook.sh
+++ b/pkgs/build-support/dart/build-dart-application/hooks/dart-fixup-hook.sh
@@ -12,7 +12,7 @@ dartFixupHook() {
     # which is not what application authors expect.
     APPLICATION_LD_LIBRARY_PATH=""
     for runtimeDependency in "${runtimeDependencies[@]}"; do
-      addToSearchPath APPLICATION_LD_LIBRARY_PATH "${runtimeDependency}/lib"
+      appendToSearchPath APPLICATION_LD_LIBRARY_PATH "${runtimeDependency}/lib"
     done
     if [[ ! -z "$APPLICATION_LD_LIBRARY_PATH" ]]; then
         wrapProgramArgs+=(--suffix LD_LIBRARY_PATH : \"$APPLICATION_LD_LIBRARY_PATH\")
diff --git a/pkgs/build-support/pkg-config-wrapper/setup-hook.sh b/pkgs/build-support/pkg-config-wrapper/setup-hook.sh
index 34f1a999a82e..38df03a1516f 100644
--- a/pkgs/build-support/pkg-config-wrapper/setup-hook.sh
+++ b/pkgs/build-support/pkg-config-wrapper/setup-hook.sh
@@ -13,8 +13,8 @@ pkgConfigWrapper_addPkgConfigPath () {
     local role_post
     getHostRoleEnvHook
 
-    addToSearchPath "PKG_CONFIG_PATH${role_post}" "$1/lib/pkgconfig"
-    addToSearchPath "PKG_CONFIG_PATH${role_post}" "$1/share/pkgconfig"
+    appendToSearchPath "PKG_CONFIG_PATH${role_post}" "$1/lib/pkgconfig"
+    appendToSearchPath "PKG_CONFIG_PATH${role_post}" "$1/share/pkgconfig"
 }
 
 # See ../setup-hooks/role.bash
diff --git a/pkgs/build-support/setup-hooks/setup-debug-info-dirs.sh b/pkgs/build-support/setup-hooks/setup-debug-info-dirs.sh
index 96bf48cf123a..8162795fe357 100644
--- a/pkgs/build-support/setup-hooks/setup-debug-info-dirs.sh
+++ b/pkgs/build-support/setup-hooks/setup-debug-info-dirs.sh
@@ -1,5 +1,5 @@
 setupDebugInfoDirs () {
-    addToSearchPath NIX_DEBUG_INFO_DIRS $1/lib/debug
+    appendToSearchPath NIX_DEBUG_INFO_DIRS $1/lib/debug
 }
 
 addEnvHooks "$targetOffset" setupDebugInfoDirs
diff --git a/pkgs/build-support/setup-hooks/win-dll-link.sh b/pkgs/build-support/setup-hooks/win-dll-link.sh
index 2c63dbfb217c..0566676753e9 100644
--- a/pkgs/build-support/setup-hooks/win-dll-link.sh
+++ b/pkgs/build-support/setup-hooks/win-dll-link.sh
@@ -3,8 +3,8 @@ fixupOutputHooks+=(_linkDLLs)
 addEnvHooks "$targetOffset" linkDLLGetFolders
 
 linkDLLGetFolders() {
-    addToSearchPath "LINK_DLL_FOLDERS" "$1/lib"
-    addToSearchPath "LINK_DLL_FOLDERS" "$1/bin"
+    appendToSearchPath "LINK_DLL_FOLDERS" "$1/lib"
+    appendToSearchPath "LINK_DLL_FOLDERS" "$1/bin"
 }
 
 _linkDLLs() {
@@ -46,7 +46,7 @@ linkDLLsInfolder() {
         local DLLPATH=""
         local outName
         for outName in $(getAllOutputNames); do
-            addToSearchPath DLLPATH "${!outName}/bin"
+            appendToSearchPath DLLPATH "${!outName}/bin"
         done
         DLLPATH="$DLLPATH:$LINK_DLL_FOLDERS"
 
diff --git a/pkgs/by-name/bu/budgie-control-center/package.nix b/pkgs/by-name/bu/budgie-control-center/package.nix
index 1e97c87364d8..e4b0dccb4aff 100644
--- a/pkgs/by-name/bu/budgie-control-center/package.nix
+++ b/pkgs/by-name/bu/budgie-control-center/package.nix
@@ -153,7 +153,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   preConfigure = ''
     # For ITS rules
-    addToSearchPath "XDG_DATA_DIRS" "${polkit.out}/share"
+    appendToSearchPath "XDG_DATA_DIRS" "${polkit.out}/share"
   '';
 
   postInstall = ''
diff --git a/pkgs/by-name/ch/chez-racket/setup-hook.sh b/pkgs/by-name/ch/chez-racket/setup-hook.sh
index 1d81489bd4e4..422840a53179 100644
--- a/pkgs/by-name/ch/chez-racket/setup-hook.sh
+++ b/pkgs/by-name/ch/chez-racket/setup-hook.sh
@@ -1,5 +1,5 @@
 addChezLibraryPath() {
-  addToSearchPath CHEZSCHEMELIBDIRS "$1/lib/csv-site"
+  appendToSearchPath CHEZSCHEMELIBDIRS "$1/lib/csv-site"
 }
 
 addEnvHooks "$targetOffset" addChezLibraryPath
diff --git a/pkgs/by-name/ch/chez/setup-hook.sh b/pkgs/by-name/ch/chez/setup-hook.sh
index 1d81489bd4e4..422840a53179 100644
--- a/pkgs/by-name/ch/chez/setup-hook.sh
+++ b/pkgs/by-name/ch/chez/setup-hook.sh
@@ -1,5 +1,5 @@
 addChezLibraryPath() {
-  addToSearchPath CHEZSCHEMELIBDIRS "$1/lib/csv-site"
+  appendToSearchPath CHEZSCHEMELIBDIRS "$1/lib/csv-site"
 }
 
 addEnvHooks "$targetOffset" addChezLibraryPath
diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
index ea2d3d2a45bb..b315bc6e7f5e 100755
--- a/pkgs/by-name/cm/cmake/setup-hook.sh
+++ b/pkgs/by-name/cm/cmake/setup-hook.sh
@@ -1,7 +1,7 @@
 addCMakeParams() {
     # NIXPKGS_CMAKE_PREFIX_PATH is like CMAKE_PREFIX_PATH except cmake
     # will not search it for programs
-    addToSearchPath NIXPKGS_CMAKE_PREFIX_PATH $1
+    appendToSearchPath NIXPKGS_CMAKE_PREFIX_PATH $1
 }
 
 fixCmakeFiles() {
@@ -155,22 +155,22 @@ makeCmakeFindLibs() {
     for flag in ${NIX_CFLAGS_COMPILE-} ${NIX_LDFLAGS-}; do
         if test -n "$isystem_seen" && test -d "$flag"; then
             isystem_seen=
-            addToSearchPath CMAKE_INCLUDE_PATH "${flag}"
+            appendToSearchPath CMAKE_INCLUDE_PATH "${flag}"
         elif test -n "$iframework_seen" && test -d "$flag"; then
             iframework_seen=
-            addToSearchPath CMAKE_FRAMEWORK_PATH "${flag}"
+            appendToSearchPath CMAKE_FRAMEWORK_PATH "${flag}"
         else
             isystem_seen=
             iframework_seen=
             case $flag in
             -I*)
-                addToSearchPath CMAKE_INCLUDE_PATH "${flag:2}"
+                appendToSearchPath CMAKE_INCLUDE_PATH "${flag:2}"
                 ;;
             -L*)
-                addToSearchPath CMAKE_LIBRARY_PATH "${flag:2}"
+                appendToSearchPath CMAKE_LIBRARY_PATH "${flag:2}"
                 ;;
             -F*)
-                addToSearchPath CMAKE_FRAMEWORK_PATH "${flag:2}"
+                appendToSearchPath CMAKE_FRAMEWORK_PATH "${flag:2}"
                 ;;
             -isystem)
                 isystem_seen=1
diff --git a/pkgs/by-name/fw/fwupd/package.nix b/pkgs/by-name/fw/fwupd/package.nix
index 7468ee58c715..7d6fb6160b70 100644
--- a/pkgs/by-name/fw/fwupd/package.nix
+++ b/pkgs/by-name/fw/fwupd/package.nix
@@ -321,7 +321,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   preCheck = ''
-    addToSearchPath XDG_DATA_DIRS "${shared-mime-info}/share"
+    appendToSearchPath XDG_DATA_DIRS "${shared-mime-info}/share"
 
     echo "12345678901234567890123456789012" > machine-id
     export NIX_REDIRECTS=/etc/machine-id=$(realpath machine-id) \
diff --git a/pkgs/by-name/gl/glib/setup-hook.sh b/pkgs/by-name/gl/glib/setup-hook.sh
index 40336f297283..9b438de0a847 100644
--- a/pkgs/by-name/gl/glib/setup-hook.sh
+++ b/pkgs/by-name/gl/glib/setup-hook.sh
@@ -2,7 +2,7 @@ make_glib_find_gsettings_schemas() {
     # For packages that need gschemas of other packages (e.g. empathy)
     for maybe_dir in "$1"/share/gsettings-schemas/*; do
         if [[ -d "$maybe_dir/glib-2.0/schemas" ]]; then
-            addToSearchPath GSETTINGS_SCHEMAS_PATH "$maybe_dir"
+            appendToSearchPath GSETTINGS_SCHEMAS_PATH "$maybe_dir"
         fi
     done
 }
@@ -21,7 +21,7 @@ glibPostInstallHook() {
         mv "$prefix/share/glib-2.0/schemas" "${!outputLib}/share/gsettings-schemas/$name/glib-2.0/"
     fi
 
-    addToSearchPath GSETTINGS_SCHEMAS_PATH "${!outputLib}/share/gsettings-schemas/$name"
+    appendToSearchPath GSETTINGS_SCHEMAS_PATH "${!outputLib}/share/gsettings-schemas/$name"
 }
 
 # gappsWrapperArgsHook expects GSETTINGS_SCHEMAS_PATH variable to be set by this.
diff --git a/pkgs/by-name/gn/gnome-control-center/package.nix b/pkgs/by-name/gn/gnome-control-center/package.nix
index 681be6eab135..81b53ff4f5fc 100644
--- a/pkgs/by-name/gn/gnome-control-center/package.nix
+++ b/pkgs/by-name/gn/gnome-control-center/package.nix
@@ -164,7 +164,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   preConfigure = ''
     # For ITS rules
-    addToSearchPath "XDG_DATA_DIRS" "${polkit.out}/share"
+    appendToSearchPath "XDG_DATA_DIRS" "${polkit.out}/share"
   '';
 
   preCheck = ''
diff --git a/pkgs/by-name/gn/gnustep-make/setup-hook.sh b/pkgs/by-name/gn/gnustep-make/setup-hook.sh
index 202084cc671d..6f038c4a070f 100644
--- a/pkgs/by-name/gn/gnustep-make/setup-hook.sh
+++ b/pkgs/by-name/gn/gnustep-make/setup-hook.sh
@@ -23,9 +23,9 @@ appendToVar preInstallPhases addGnustepInstallFlags
 addGNUstepEnvVars() {
     local filename
 
-    gsAddToSearchPath() {
+    gsAppendToSearchPath() {
         if [[ -d "$2" && "${!1-}" != *"$2"* ]]; then
-            addToSearchPath "$1" "$2"
+            appendToSearchPath "$1" "$2"
         fi
     }
 
@@ -48,17 +48,17 @@ addGNUstepEnvVars() {
 
     export NIX_GNUSTEP_MAKEFILES_ADDITIONAL
 
-    gsAddToSearchPath NIX_GNUSTEP_SYSTEM_APPS "$1/lib/GNUstep/Applications"
-    gsAddToSearchPath NIX_GNUSTEP_SYSTEM_ADMIN_APPS "$1/lib/GNUstep/Applications"
-    gsAddToSearchPath NIX_GNUSTEP_SYSTEM_WEB_APPS "$1/lib/GNUstep/WebApplications"
-    gsAddToSearchPath NIX_GNUSTEP_SYSTEM_TOOLS "$1/bin"
-    gsAddToSearchPath NIX_GNUSTEP_SYSTEM_ADMIN_TOOLS "$1/sbin"
-    gsAddToSearchPath NIX_GNUSTEP_SYSTEM_LIBRARY "$1/lib/GNUstep"
+    gsAppendToSearchPath NIX_GNUSTEP_SYSTEM_APPS "$1/lib/GNUstep/Applications"
+    gsAppendToSearchPath NIX_GNUSTEP_SYSTEM_ADMIN_APPS "$1/lib/GNUstep/Applications"
+    gsAppendToSearchPath NIX_GNUSTEP_SYSTEM_WEB_APPS "$1/lib/GNUstep/WebApplications"
+    gsAppendToSearchPath NIX_GNUSTEP_SYSTEM_TOOLS "$1/bin"
+    gsAppendToSearchPath NIX_GNUSTEP_SYSTEM_ADMIN_TOOLS "$1/sbin"
+    gsAppendToSearchPath NIX_GNUSTEP_SYSTEM_LIBRARY "$1/lib/GNUstep"
     gsAddToIncludeSearchPath NIX_GNUSTEP_SYSTEM_HEADERS "$1/include"
-    gsAddToSearchPath NIX_GNUSTEP_SYSTEM_LIBRARIES "$1/lib"
-    gsAddToSearchPath NIX_GNUSTEP_SYSTEM_DOC "$1/share/GNUstep/Documentation"
-    gsAddToSearchPath NIX_GNUSTEP_SYSTEM_DOC_MAN "$1/share/man"
-    gsAddToSearchPath NIX_GNUSTEP_SYSTEM_DOC_INFO "$1/share/info"
+    gsAppendToSearchPath NIX_GNUSTEP_SYSTEM_LIBRARIES "$1/lib"
+    gsAppendToSearchPath NIX_GNUSTEP_SYSTEM_DOC "$1/share/GNUstep/Documentation"
+    gsAppendToSearchPath NIX_GNUSTEP_SYSTEM_DOC_MAN "$1/share/man"
+    gsAppendToSearchPath NIX_GNUSTEP_SYSTEM_DOC_INFO "$1/share/info"
 }
 addEnvHooks "$targetOffset" addGNUstepEnvVars
 
diff --git a/pkgs/by-name/gp/gparted/package.nix b/pkgs/by-name/gp/gparted/package.nix
index 6fd2daa147b2..549ed8e3447e 100644
--- a/pkgs/by-name/gp/gparted/package.nix
+++ b/pkgs/by-name/gp/gparted/package.nix
@@ -68,7 +68,7 @@ stdenv.mkDerivation rec {
 
   preConfigure = ''
     # For ITS rules
-    addToSearchPath "XDG_DATA_DIRS" "${polkit.out}/share"
+    appendToSearchPath "XDG_DATA_DIRS" "${polkit.out}/share"
   '';
 
   preFixup = ''
diff --git a/pkgs/by-name/gr/grilo/setup-hook.sh b/pkgs/by-name/gr/grilo/setup-hook.sh
index 9337c520a207..164f62be00f3 100644
--- a/pkgs/by-name/gr/grilo/setup-hook.sh
+++ b/pkgs/by-name/gr/grilo/setup-hook.sh
@@ -1,6 +1,6 @@
 make_grilo_find_plugins() {
     if [ -d "$1"/lib/grilo-0.3 ]; then
-        addToSearchPath GRL_PLUGIN_PATH "$1/lib/grilo-0.3"
+        appendToSearchPath GRL_PLUGIN_PATH "$1/lib/grilo-0.3"
     fi
 }
 
diff --git a/pkgs/by-name/ha/hare/setup-hook.sh b/pkgs/by-name/ha/hare/setup-hook.sh
index 388ed9bcf25f..bb84bf4100b3 100644
--- a/pkgs/by-name/ha/hare/setup-hook.sh
+++ b/pkgs/by-name/ha/hare/setup-hook.sh
@@ -3,14 +3,14 @@
 addHarepath() {
     local -r thirdparty="${1-}/src/hare/third-party"
     if [[ -d "$thirdparty" ]]; then
-        addToSearchPath HAREPATH "$thirdparty"
+        appendToSearchPath HAREPATH "$thirdparty"
     fi
 }
 
 # Hare's stdlib should come after its third party libs, since the latter may
 # expand or shadow the former.
 readonly hareSetStdlibPhase='
-addToSearchPath HAREPATH "@hare_stdlib@"
+appendToSearchPath HAREPATH "@hare_stdlib@"
 '
 readonly hareInfoPhase='
 echoCmd "HARECACHE" "$HARECACHE"
diff --git a/pkgs/by-name/hi/hicolor-icon-theme/setup-hook.sh b/pkgs/by-name/hi/hicolor-icon-theme/setup-hook.sh
index df7cac08b058..40f1d93d42c5 100644
--- a/pkgs/by-name/hi/hicolor-icon-theme/setup-hook.sh
+++ b/pkgs/by-name/hi/hicolor-icon-theme/setup-hook.sh
@@ -5,7 +5,7 @@ hicolorIconThemeHook() {
 
     # where to find icon themes
     if [ -d "$1/share/icons" ]; then
-      addToSearchPath XDG_ICON_DIRS "$1/share"
+      appendToSearchPath XDG_ICON_DIRS "$1/share"
     fi
 }
 
diff --git a/pkgs/by-name/li/librep/setup-hook.sh b/pkgs/by-name/li/librep/setup-hook.sh
index 4d875b693304..2be9c0bd4564 100644
--- a/pkgs/by-name/li/librep/setup-hook.sh
+++ b/pkgs/by-name/li/librep/setup-hook.sh
@@ -1,5 +1,5 @@
 addRepDLLoadPath () {
-    addToSearchPath REP_DL_LOAD_PATH $1/lib/rep
+    appendToSearchPath REP_DL_LOAD_PATH $1/lib/rep
 }
 
 addEnvHooks "$hostOffset" addRepDLLoadPath
diff --git a/pkgs/by-name/ob/obex_data_server/package.nix b/pkgs/by-name/ob/obex_data_server/package.nix
index d38525342c41..5e0a20f22e7e 100644
--- a/pkgs/by-name/ob/obex_data_server/package.nix
+++ b/pkgs/by-name/ob/obex_data_server/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
   patches = [ ./obex-data-server-0.4.6-build-fixes-1.patch ];
 
   preConfigure = ''
-    addToSearchPath PKG_CONFIG_PATH ${openobex}/lib64/pkgconfig
+    appendToSearchPath PKG_CONFIG_PATH ${openobex}/lib64/pkgconfig
     export PKG_CONFIG_PATH="${dbus.dev}/lib/pkgconfig:$PKG_CONFIG_PATH"
   '';
 
diff --git a/pkgs/by-name/pa/patchPpdFilesHook/patch-ppd-hook.sh b/pkgs/by-name/pa/patchPpdFilesHook/patch-ppd-hook.sh
index 822714636415..d83bd83f2abe 100644
--- a/pkgs/by-name/pa/patchPpdFilesHook/patch-ppd-hook.sh
+++ b/pkgs/by-name/pa/patchPpdFilesHook/patch-ppd-hook.sh
@@ -71,15 +71,15 @@ patchPpdFileCommands () {
     # * `/lib/cups/filter' before `/bin`
     # * add HOST_PATH at end, so we don't miss anything
     for path in $(getAllOutputNames); do
-        addToSearchPath cupspath "${!path}/lib/cups/filter"
-        addToSearchPath cupspath "${!path}/bin"
+        appendToSearchPath cupspath "${!path}/lib/cups/filter"
+        appendToSearchPath cupspath "${!path}/bin"
     done
     for path in ${pkgsHostTarget+"${pkgsHostTarget[@]}"}; do
-        addToSearchPath cupspath "$path/lib/cups/filter"
-        addToSearchPath cupspath "$path/bin"
+        appendToSearchPath cupspath "$path/lib/cups/filter"
+        appendToSearchPath cupspath "$path/bin"
     done
     while read -r -d : path; do
-        addToSearchPath cupspath "$path"
+        appendToSearchPath cupspath "$path"
     done  <<< "${HOST_PATH:+"${HOST_PATH}:"}"
 
     # create list of compressed ppd files
diff --git a/pkgs/by-name/ro/root/setup-hook.sh b/pkgs/by-name/ro/root/setup-hook.sh
index e8af80d602b0..253119b60b5f 100644
--- a/pkgs/by-name/ro/root/setup-hook.sh
+++ b/pkgs/by-name/ro/root/setup-hook.sh
@@ -5,7 +5,7 @@ thisroot () {
 postHooks+=(thisroot)
 
 addRootIncludePath() {
-    addToSearchPath ROOT_INCLUDE_PATH $1/include
+    appendToSearchPath ROOT_INCLUDE_PATH $1/include
 }
 
 addEnvHooks "$targetOffset" addRootIncludePath
diff --git a/pkgs/by-name/ro/root5/setup-hook.sh b/pkgs/by-name/ro/root5/setup-hook.sh
index 7affd21012eb..4e53bc1d325c 100644
--- a/pkgs/by-name/ro/root5/setup-hook.sh
+++ b/pkgs/by-name/ro/root5/setup-hook.sh
@@ -13,7 +13,7 @@ thisroot () {
 postHooks+=(thisroot)
 
 addRootIncludePath() {
-    addToSearchPath ROOT_INCLUDE_PATH $1/include
+    appendToSearchPath ROOT_INCLUDE_PATH $1/include
 }
 
 addEnvHooks "$targetOffset" addRootIncludePath
diff --git a/pkgs/by-name/se/seahorse/package.nix b/pkgs/by-name/se/seahorse/package.nix
index 1abdef69c734..6f14c4fd6ea5 100644
--- a/pkgs/by-name/se/seahorse/package.nix
+++ b/pkgs/by-name/se/seahorse/package.nix
@@ -87,7 +87,7 @@ stdenv.mkDerivation rec {
     # Add “org.gnome.crypto.pgp” GSettings schema to path
     # to make it available for “gpgme-backend” test.
     # It is used by Seahorse’s internal “common” library.
-    addToSearchPath XDG_DATA_DIRS "${glib.getSchemaDataDirPath gcr}"
+    appendToSearchPath XDG_DATA_DIRS "${glib.getSchemaDataDirPath gcr}"
     # The same test also requires home directory so that it can store settings.
     export HOME=$TMPDIR
   '';
diff --git a/pkgs/by-name/vk/vkdevicechooser/package.nix b/pkgs/by-name/vk/vkdevicechooser/package.nix
index 2af58ec88424..f534789cbcb3 100644
--- a/pkgs/by-name/vk/vkdevicechooser/package.nix
+++ b/pkgs/by-name/vk/vkdevicechooser/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
 
   # Help vulkan-loader find the layer
   setupHook = writeText "setup-hook" ''
-    addToSearchPath XDG_DATA_DIRS @out@/share
+    appendToSearchPath XDG_DATA_DIRS @out@/share
   '';
 
   # Include absolute paths to layer libraries in their associated
diff --git a/pkgs/by-name/vu/vulkan-extension-layer/package.nix b/pkgs/by-name/vu/vulkan-extension-layer/package.nix
index 2a65766295dd..794c0de6fbfe 100644
--- a/pkgs/by-name/vu/vulkan-extension-layer/package.nix
+++ b/pkgs/by-name/vu/vulkan-extension-layer/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
 
   # Help vulkan-loader find the validation layers
   setupHook = writeText "setup-hook" ''
-    addToSearchPath XDG_DATA_DIRS @out@/share
+    appendToSearchPath XDG_DATA_DIRS @out@/share
   '';
 
   # Tests are not for gpu-less and headless environments
diff --git a/pkgs/by-name/wr/wrapGNUstepAppsHook/wrapGNUstepAppsHook.sh b/pkgs/by-name/wr/wrapGNUstepAppsHook/wrapGNUstepAppsHook.sh
index 8218ff1e7746..db7e3a13cdb2 100644
--- a/pkgs/by-name/wr/wrapGNUstepAppsHook/wrapGNUstepAppsHook.sh
+++ b/pkgs/by-name/wr/wrapGNUstepAppsHook/wrapGNUstepAppsHook.sh
@@ -32,9 +32,9 @@ if [[ -z "${__nix_wrapGNUstepAppsHook-}" ]]; then
 
         echo "writing GNUstep config file"
 
-        gsAddToSearchPath() {
+        gsAppendToSearchPath() {
             if [[ -d "$2" && "${!1-}" != *"$2"* ]]; then
-                addToSearchPath "$1" "$2"
+                appendToSearchPath "$1" "$2"
             fi
         }
 
@@ -50,17 +50,17 @@ if [[ -z "${__nix_wrapGNUstepAppsHook-}" ]]; then
             fi
         }
 
-        gsAddToSearchPath NIX_GNUSTEP_SYSTEM_APPS "$out/lib/GNUstep/Applications"
-        gsAddToSearchPath NIX_GNUSTEP_SYSTEM_ADMIN_APPS "$out/lib/GNUstep/Applications"
-        gsAddToSearchPath NIX_GNUSTEP_SYSTEM_WEB_APPS "$out/lib/GNUstep/WebApplications"
-        gsAddToSearchPath NIX_GNUSTEP_SYSTEM_TOOLS "$out/bin"
-        gsAddToSearchPath NIX_GNUSTEP_SYSTEM_ADMIN_TOOLS "$out/sbin"
-        gsAddToSearchPath NIX_GNUSTEP_SYSTEM_LIBRARY "$out/lib/GNUstep"
+        gsAppendToSearchPath NIX_GNUSTEP_SYSTEM_APPS "$out/lib/GNUstep/Applications"
+        gsAppendToSearchPath NIX_GNUSTEP_SYSTEM_ADMIN_APPS "$out/lib/GNUstep/Applications"
+        gsAppendToSearchPath NIX_GNUSTEP_SYSTEM_WEB_APPS "$out/lib/GNUstep/WebApplications"
+        gsAppendToSearchPath NIX_GNUSTEP_SYSTEM_TOOLS "$out/bin"
+        gsAppendToSearchPath NIX_GNUSTEP_SYSTEM_ADMIN_TOOLS "$out/sbin"
+        gsAppendToSearchPath NIX_GNUSTEP_SYSTEM_LIBRARY "$out/lib/GNUstep"
         gsAddToIncludeSearchPath NIX_GNUSTEP_SYSTEM_HEADERS "$out/include"
-        gsAddToSearchPath NIX_GNUSTEP_SYSTEM_LIBRARIES "$out/lib"
-        gsAddToSearchPath NIX_GNUSTEP_SYSTEM_DOC "$out/share/GNUstep/Documentation"
-        gsAddToSearchPath NIX_GNUSTEP_SYSTEM_DOC_MAN "$out/share/man"
-        gsAddToSearchPath NIX_GNUSTEP_SYSTEM_DOC_INFO "$out/share/info"
+        gsAppendToSearchPath NIX_GNUSTEP_SYSTEM_LIBRARIES "$out/lib"
+        gsAppendToSearchPath NIX_GNUSTEP_SYSTEM_DOC "$out/share/GNUstep/Documentation"
+        gsAppendToSearchPath NIX_GNUSTEP_SYSTEM_DOC_MAN "$out/share/man"
+        gsAppendToSearchPath NIX_GNUSTEP_SYSTEM_DOC_INFO "$out/share/info"
 
         for var in "${gnustepConfigVars[@]}"; do
             if [[ -n "${!var-}" ]]; then
diff --git a/pkgs/development/ada-modules/gprbuild/gpr-project-path-hook.sh b/pkgs/development/ada-modules/gprbuild/gpr-project-path-hook.sh
index f98b2ab9e58d..d21ef3c01ab1 100644
--- a/pkgs/development/ada-modules/gprbuild/gpr-project-path-hook.sh
+++ b/pkgs/development/ada-modules/gprbuild/gpr-project-path-hook.sh
@@ -2,7 +2,7 @@ addAdaObjectsPath() {
     local role_post
     getHostRoleEnvHook
 
-    addToSearchPath "GPR_PROJECT_PATH${role_post}" "$1/share/gpr"
+    appendToSearchPath "GPR_PROJECT_PATH${role_post}" "$1/share/gpr"
 }
 
 addEnvHooks "$targetOffset" addAdaObjectsPath
diff --git a/pkgs/development/beam-modules/build-erlang-mk.nix b/pkgs/development/beam-modules/build-erlang-mk.nix
index c5e8e6b5ad18..050228e7cd20 100644
--- a/pkgs/development/beam-modules/build-erlang-mk.nix
+++ b/pkgs/development/beam-modules/build-erlang-mk.nix
@@ -53,7 +53,7 @@ let
         setupHook =
           if setupHook == null then
             writeText "setupHook.sh" ''
-              addToSearchPath ERL_LIBS "$1/lib/erlang/lib"
+              appendToSearchPath ERL_LIBS "$1/lib/erlang/lib"
             ''
           else
             setupHook;
diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
index dd2d3f7dea97..8bc47e4a0ef6 100644
--- a/pkgs/development/beam-modules/build-mix.nix
+++ b/pkgs/development/beam-modules/build-mix.nix
@@ -64,7 +64,7 @@ let
         # http://erlang.org/doc/man/code.html#code-path
         # Mix also searches the code path when compiling with the --no-deps-check flag
         setupHook = attrs.setupHook or writeText "setupHook.sh" ''
-          addToSearchPath ERL_LIBS "$1/lib/erlang/lib"
+          appendToSearchPath ERL_LIBS "$1/lib/erlang/lib"
         '';
 
         buildInputs = buildInputs ++ [ ];
diff --git a/pkgs/development/beam-modules/build-rebar3.nix b/pkgs/development/beam-modules/build-rebar3.nix
index 781b6a7a78fe..a6e062b8d07f 100644
--- a/pkgs/development/beam-modules/build-rebar3.nix
+++ b/pkgs/development/beam-modules/build-rebar3.nix
@@ -73,7 +73,7 @@ let
         dontStrip = false;
 
         setupHook = writeText "setupHook.sh" ''
-          addToSearchPath ERL_LIBS "$1/lib/erlang/lib/"
+          appendToSearchPath ERL_LIBS "$1/lib/erlang/lib/"
         '';
 
         postPatch =
diff --git a/pkgs/development/beam-modules/hex/default.nix b/pkgs/development/beam-modules/hex/default.nix
index 74de36b9269e..9edadb0c3fe0 100644
--- a/pkgs/development/beam-modules/hex/default.nix
+++ b/pkgs/development/beam-modules/hex/default.nix
@@ -28,7 +28,7 @@ let
       };
 
       setupHook = writeText "setupHook.sh" ''
-        addToSearchPath ERL_LIBS "$1/lib/erlang/lib/"
+        appendToSearchPath ERL_LIBS "$1/lib/erlang/lib/"
       '';
 
       dontStrip = true;
diff --git a/pkgs/development/beam-modules/webdriver/default.nix b/pkgs/development/beam-modules/webdriver/default.nix
index f8abc24c14ed..15be530916d8 100644
--- a/pkgs/development/beam-modules/webdriver/default.nix
+++ b/pkgs/development/beam-modules/webdriver/default.nix
@@ -28,7 +28,7 @@ let
       };
 
       setupHook = writeText "setupHook.sh" ''
-        addToSearchPath ERL_LIBS "$1/lib/erlang/lib/"
+        appendToSearchPath ERL_LIBS "$1/lib/erlang/lib/"
       '';
 
       buildInputs = [ erlang ];
diff --git a/pkgs/development/compilers/chicken/4/setup-hook.sh b/pkgs/development/compilers/chicken/4/setup-hook.sh
index 661dc08c090c..3807c2bcd586 100644
--- a/pkgs/development/compilers/chicken/4/setup-hook.sh
+++ b/pkgs/development/compilers/chicken/4/setup-hook.sh
@@ -1,5 +1,5 @@
 addChickenRepositoryPath() {
-    addToSearchPathWithCustomDelimiter : CHICKEN_REPOSITORY_EXTRA "$1/lib/chicken/8/"
+    appendToSearchPathWithCustomDelimiter : CHICKEN_REPOSITORY_EXTRA "$1/lib/chicken/8/"
     export CHICKEN_INCLUDE_PATH="$1/share${CHICKEN_INCLUDE_PATH:+;$CHICKEN_INCLUDE_PATH}"
 }
 
diff --git a/pkgs/development/compilers/chicken/5/setup-hook.sh b/pkgs/development/compilers/chicken/5/setup-hook.sh
index 55324c05508e..47c4fb6d7be3 100644
--- a/pkgs/development/compilers/chicken/5/setup-hook.sh
+++ b/pkgs/development/compilers/chicken/5/setup-hook.sh
@@ -1,6 +1,6 @@
 addChickenRepositoryPath() {
-    addToSearchPathWithCustomDelimiter : CHICKEN_REPOSITORY_PATH "$1/lib/chicken/11"
-    addToSearchPathWithCustomDelimiter : CHICKEN_INCLUDE_PATH "$1/share"
+    appendToSearchPathWithCustomDelimiter : CHICKEN_REPOSITORY_PATH "$1/lib/chicken/11"
+    appendToSearchPathWithCustomDelimiter : CHICKEN_INCLUDE_PATH "$1/share"
 }
 
 addEnvHooks "$targetOffset" addChickenRepositoryPath
diff --git a/pkgs/development/compilers/dotnet/vmr.nix b/pkgs/development/compilers/dotnet/vmr.nix
index 30923aa65d34..67888d1df87e 100644
--- a/pkgs/development/compilers/dotnet/vmr.nix
+++ b/pkgs/development/compilers/dotnet/vmr.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation rec {
 
   # TODO: fix this in the binary sdk packages
   preHook = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    addToSearchPath DYLD_LIBRARY_PATH "${_icu}/lib"
+    appendToSearchPath DYLD_LIBRARY_PATH "${_icu}/lib"
     export DYLD_LIBRARY_PATH
   '';
 
diff --git a/pkgs/development/compilers/flutter/wrapper.nix b/pkgs/development/compilers/flutter/wrapper.nix
index 57f945477f41..b360c6ff16c2 100644
--- a/pkgs/development/compilers/flutter/wrapper.nix
+++ b/pkgs/development/compilers/flutter/wrapper.nix
@@ -174,7 +174,7 @@ in
             ) [ ] pkgConfigPackages
           )
         }; do
-          addToSearchPath FLUTTER_PKG_CONFIG_PATH "$path"
+          appendToSearchPath FLUTTER_PKG_CONFIG_PATH "$path"
         done
 
         mkdir -p $out/bin
diff --git a/pkgs/development/compilers/haxe/setup-hook.sh b/pkgs/development/compilers/haxe/setup-hook.sh
index e6496107a5ee..79f401cac75d 100644
--- a/pkgs/development/compilers/haxe/setup-hook.sh
+++ b/pkgs/development/compilers/haxe/setup-hook.sh
@@ -1,6 +1,6 @@
 addHaxeLibPath() {
   if [ ! -d "$1/lib/haxe/std" ]; then
-    addToSearchPath HAXELIB_PATH "$1/lib/haxe"
+    appendToSearchPath HAXELIB_PATH "$1/lib/haxe"
   fi
 }
 
diff --git a/pkgs/development/compilers/vala/setup-hook.sh b/pkgs/development/compilers/vala/setup-hook.sh
index 5e7bc352718f..e9dd2fbf58c7 100644
--- a/pkgs/development/compilers/vala/setup-hook.sh
+++ b/pkgs/development/compilers/vala/setup-hook.sh
@@ -1,7 +1,7 @@
 make_vala_find_vapi_files() {
     # XDG_DATA_DIRS: required for finding .vapi files
     if [ -d "$1/share/vala/vapi" -o -d "$1/share/vala-@apiVersion@/vapi" ]; then
-      addToSearchPath XDG_DATA_DIRS $1/share
+      appendToSearchPath XDG_DATA_DIRS $1/share
     fi
 }
 
diff --git a/pkgs/development/compilers/yosys/setup-hook.sh b/pkgs/development/compilers/yosys/setup-hook.sh
index d01bbdd1a8c1..68c8f4106c1e 100644
--- a/pkgs/development/compilers/yosys/setup-hook.sh
+++ b/pkgs/development/compilers/yosys/setup-hook.sh
@@ -1,5 +1,5 @@
 addYosysPluginPath() {
-  addToSearchPath NIX_YOSYS_PLUGIN_DIRS "$1/share/yosys/plugins"
+  appendToSearchPath NIX_YOSYS_PLUGIN_DIRS "$1/share/yosys/plugins"
 }
 
 addEnvHooks "$targetOffset" addYosysPluginPath
diff --git a/pkgs/development/cuda-modules/setup-hooks/setup-cuda-hook.sh b/pkgs/development/cuda-modules/setup-hooks/setup-cuda-hook.sh
index 7586f9f4b414..120b5fab7e14 100644
--- a/pkgs/development/cuda-modules/setup-hooks/setup-cuda-hook.sh
+++ b/pkgs/development/cuda-modules/setup-hooks/setup-cuda-hook.sh
@@ -48,9 +48,9 @@ setupCUDAToolkit_ROOT() {
     (( "${NIX_DEBUG:-0}" >= 1 )) && echo "setupCUDAToolkit_ROOT: cudaHostPathsSeen=${!cudaHostPathsSeen[*]}" >&2
 
     for path in "${!cudaHostPathsSeen[@]}" ; do
-        addToSearchPathWithCustomDelimiter ";" CUDAToolkit_ROOT "$path"
+        appendToSearchPathWithCustomDelimiter ";" CUDAToolkit_ROOT "$path"
         if [[ -d "$path/include" ]] ; then
-            addToSearchPathWithCustomDelimiter ";" CUDAToolkit_INCLUDE_DIR "$path/include"
+            appendToSearchPathWithCustomDelimiter ";" CUDAToolkit_INCLUDE_DIR "$path/include"
         fi
     done
 
diff --git a/pkgs/development/interpreters/emilua/setup-hook.sh b/pkgs/development/interpreters/emilua/setup-hook.sh
index 034b52796468..c8fbea80e677 100644
--- a/pkgs/development/interpreters/emilua/setup-hook.sh
+++ b/pkgs/development/interpreters/emilua/setup-hook.sh
@@ -1,5 +1,5 @@
 addEmiluaPath() {
-  addToSearchPathWithCustomDelimiter : EMILUA_PATH $1/@sitePackages@
+  appendToSearchPathWithCustomDelimiter : EMILUA_PATH $1/@sitePackages@
 }
 
 toEmiluaPath() {
diff --git a/pkgs/development/interpreters/guile/setup-hook-1.8.sh b/pkgs/development/interpreters/guile/setup-hook-1.8.sh
index 9a6ffb793a78..945b66cbeb9b 100644
--- a/pkgs/development/interpreters/guile/setup-hook-1.8.sh
+++ b/pkgs/development/interpreters/guile/setup-hook-1.8.sh
@@ -1,6 +1,6 @@
 addGuileLibPath () {
     if test -d "$1/share/guile/site"; then
-        addToSearchPath GUILE_LOAD_PATH "$1/share/guile/site"
+        appendToSearchPath GUILE_LOAD_PATH "$1/share/guile/site"
     fi
 }
 
diff --git a/pkgs/development/interpreters/guile/setup-hook-2.0.sh b/pkgs/development/interpreters/guile/setup-hook-2.0.sh
index 9ef0fae011b5..ccdf07ac5cf7 100644
--- a/pkgs/development/interpreters/guile/setup-hook-2.0.sh
+++ b/pkgs/development/interpreters/guile/setup-hook-2.0.sh
@@ -1,18 +1,18 @@
 addGuileLibPath () {
     if test -d "$1/share/guile/site/2.0"; then
-        addToSearchPath GUILE_LOAD_PATH "$1/share/guile/site/2.0"
-        addToSearchPath GUILE_LOAD_COMPILED_PATH "$1/share/guile/site/2.0"
+        appendToSearchPath GUILE_LOAD_PATH "$1/share/guile/site/2.0"
+        appendToSearchPath GUILE_LOAD_COMPILED_PATH "$1/share/guile/site/2.0"
     elif test -d "$1/share/guile/site"; then
-        addToSearchPath GUILE_LOAD_PATH "$1/share/guile/site"
-        addToSearchPath GUILE_LOAD_COMPILED_PATH "$1/share/guile/site"
+        appendToSearchPath GUILE_LOAD_PATH "$1/share/guile/site"
+        appendToSearchPath GUILE_LOAD_COMPILED_PATH "$1/share/guile/site"
     fi
 
     if test -d "$1/lib/guile/2.0/ccache"; then
-        addToSearchPath GUILE_LOAD_COMPILED_PATH "$1/lib/guile/2.0/ccache"
+        appendToSearchPath GUILE_LOAD_COMPILED_PATH "$1/lib/guile/2.0/ccache"
     fi
 
     if test -d "$1/lib/guile/2.0/site-ccache"; then
-        addToSearchPath GUILE_LOAD_COMPILED_PATH "$1/lib/guile/2.0/site-ccache"
+        appendToSearchPath GUILE_LOAD_COMPILED_PATH "$1/lib/guile/2.0/site-ccache"
     fi
 }
 
diff --git a/pkgs/development/interpreters/guile/setup-hook-2.2.sh b/pkgs/development/interpreters/guile/setup-hook-2.2.sh
index 932a5b6c41e6..f7b39e70ce06 100644
--- a/pkgs/development/interpreters/guile/setup-hook-2.2.sh
+++ b/pkgs/development/interpreters/guile/setup-hook-2.2.sh
@@ -1,18 +1,18 @@
 addGuileLibPath () {
     if test -d "$1/share/guile/site/2.2"; then
-        addToSearchPath GUILE_LOAD_PATH "$1/share/guile/site/2.2"
-        addToSearchPath GUILE_LOAD_COMPILED_PATH "$1/share/guile/site/2.2"
+        appendToSearchPath GUILE_LOAD_PATH "$1/share/guile/site/2.2"
+        appendToSearchPath GUILE_LOAD_COMPILED_PATH "$1/share/guile/site/2.2"
     elif test -d "$1/share/guile/site"; then
-        addToSearchPath GUILE_LOAD_PATH "$1/share/guile/site"
-        addToSearchPath GUILE_LOAD_COMPILED_PATH "$1/share/guile/site"
+        appendToSearchPath GUILE_LOAD_PATH "$1/share/guile/site"
+        appendToSearchPath GUILE_LOAD_COMPILED_PATH "$1/share/guile/site"
     fi
 
     if test -d "$1/lib/guile/2.2/ccache"; then
-        addToSearchPath GUILE_LOAD_COMPILED_PATH "$1/lib/guile/2.2/ccache"
+        appendToSearchPath GUILE_LOAD_COMPILED_PATH "$1/lib/guile/2.2/ccache"
     fi
 
     if test -d "$1/lib/guile/2.2/site-ccache"; then
-        addToSearchPath GUILE_LOAD_COMPILED_PATH "$1/lib/guile/2.2/site-ccache"
+        appendToSearchPath GUILE_LOAD_COMPILED_PATH "$1/lib/guile/2.2/site-ccache"
     fi
 }
 
diff --git a/pkgs/development/interpreters/guile/setup-hook-3.0.sh b/pkgs/development/interpreters/guile/setup-hook-3.0.sh
index 1a71e82d13a2..7646a7f7bafd 100644
--- a/pkgs/development/interpreters/guile/setup-hook-3.0.sh
+++ b/pkgs/development/interpreters/guile/setup-hook-3.0.sh
@@ -1,24 +1,24 @@
 addGuileLibPath () {
     if test -d "$1/share/guile/site/3.0"; then
-        addToSearchPath GUILE_LOAD_PATH "$1/share/guile/site/3.0"
-        addToSearchPath GUILE_LOAD_COMPILED_PATH "$1/share/guile/site/3.0"
-        addToSearchPath GUILE_EXTENSIONS_PATH "$1/share/guile/site/3.0"
+        appendToSearchPath GUILE_LOAD_PATH "$1/share/guile/site/3.0"
+        appendToSearchPath GUILE_LOAD_COMPILED_PATH "$1/share/guile/site/3.0"
+        appendToSearchPath GUILE_EXTENSIONS_PATH "$1/share/guile/site/3.0"
     elif test -d "$1/share/guile/site"; then
-        addToSearchPath GUILE_LOAD_PATH "$1/share/guile/site"
-        addToSearchPath GUILE_LOAD_COMPILED_PATH "$1/share/guile/site"
-        addToSearchPath GUILE_EXTENSIONS_PATH "$1/share/guile/site"
+        appendToSearchPath GUILE_LOAD_PATH "$1/share/guile/site"
+        appendToSearchPath GUILE_LOAD_COMPILED_PATH "$1/share/guile/site"
+        appendToSearchPath GUILE_EXTENSIONS_PATH "$1/share/guile/site"
     fi
 
     if test -d "$1/lib/guile/3.0/ccache"; then
-        addToSearchPath GUILE_LOAD_COMPILED_PATH "$1/lib/guile/3.0/ccache"
+        appendToSearchPath GUILE_LOAD_COMPILED_PATH "$1/lib/guile/3.0/ccache"
     fi
 
     if test -d "$1/lib/guile/3.0/site-ccache"; then
-        addToSearchPath GUILE_LOAD_COMPILED_PATH "$1/lib/guile/3.0/site-ccache"
+        appendToSearchPath GUILE_LOAD_COMPILED_PATH "$1/lib/guile/3.0/site-ccache"
     fi
 
     if test -d "$1/lib/guile/3.0/extensions"; then
-        addToSearchPath GUILE_EXTENSIONS_PATH "$1/lib/guile/3.0/extensions"
+        appendToSearchPath GUILE_EXTENSIONS_PATH "$1/lib/guile/3.0/extensions"
     fi
 }
 
diff --git a/pkgs/development/interpreters/jruby/default.nix b/pkgs/development/interpreters/jruby/default.nix
index c35331aba57b..6ae02d1ed3d9 100644
--- a/pkgs/development/interpreters/jruby/default.nix
+++ b/pkgs/development/interpreters/jruby/default.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/nix-support
     cat > $out/nix-support/setup-hook <<EOF
       addGemPath() {
-        addToSearchPath GEM_PATH \$1/${finalAttrs.passthru.gemPath}
+        appendToSearchPath GEM_PATH \$1/${finalAttrs.passthru.gemPath}
       }
 
       addEnvHooks "$hostOffset" addGemPath
diff --git a/pkgs/development/interpreters/lua-5/utils.sh b/pkgs/development/interpreters/lua-5/utils.sh
index 88b5f96e1394..c554fbbbda61 100644
--- a/pkgs/development/interpreters/lua-5/utils.sh
+++ b/pkgs/development/interpreters/lua-5/utils.sh
@@ -96,7 +96,7 @@ _addToLuaPath() {
 
   cd - >/dev/null
 
-  addToSearchPath program_PATH "$dir"/bin
+  appendToSearchPath program_PATH "$dir"/bin
 
   # Inspect the propagated inputs (if they exist) and recur on them.
   local prop="$dir/nix-support/propagated-build-inputs"
diff --git a/pkgs/development/interpreters/octave/wrap.sh b/pkgs/development/interpreters/octave/wrap.sh
index a5969fca2a96..28a09b896260 100644
--- a/pkgs/development/interpreters/octave/wrap.sh
+++ b/pkgs/development/interpreters/octave/wrap.sh
@@ -101,8 +101,8 @@ buildOctavePath() {
     program_PATH=
     octavePathsSeen["$out"]=1
     octavePathsSeen["@octave@"]=1
-    addToSearchPath program_PATH "$out/bin"
-    addToSearchPath program_PATH "@octave@/bin"
+    appendToSearchPath program_PATH "$out/bin"
+    appendToSearchPath program_PATH "@octave@/bin"
     echo "program_PATH to change to is: $program_PATH"
     for path in $pathsToSearch; do
     echo "Recurse to propagated-build-input: $path"
@@ -118,9 +118,9 @@ _addToOctavePath() {
     # Stop if we've already visited this path.
     if [ -n "${octavePathsSeen[$dir]}" ]; then return; fi
     octavePathsSeen[$dir]=1
-    # addToSearchPath is defined in stdenv/generic/setup.sh. It has the effect
+    # appendToSearchPath is defined in stdenv/generic/setup.sh. It has the effect
     # of calling `export X=$dir/...:$X`.
-    addToSearchPath program_PATH $dir/bin
+    appendToSearchPath program_PATH $dir/bin
 
     # Inspect the propagated inputs (if they exist) and recur on them.
     local prop="$dir/nix-support/propagated-build-inputs"
diff --git a/pkgs/development/interpreters/perl/setup-hook-cross.sh b/pkgs/development/interpreters/perl/setup-hook-cross.sh
index a7aad6f2453e..ce31aa2a2b98 100644
--- a/pkgs/development/interpreters/perl/setup-hook-cross.sh
+++ b/pkgs/development/interpreters/perl/setup-hook-cross.sh
@@ -1,12 +1,12 @@
 addPerlLibPath () {
-    addToSearchPath PERL5LIB $1/lib/perl5/site_perl/@version@
-    addToSearchPath PERL5LIB $1/lib/perl5/site_perl/cross_perl/@version@
+    appendToSearchPath PERL5LIB $1/lib/perl5/site_perl/@version@
+    appendToSearchPath PERL5LIB $1/lib/perl5/site_perl/cross_perl/@version@
     # Adding the arch-specific directory is morally incorrect, as
     # miniperl can't load the native modules there. However, it can
     # (and sometimes needs to) load and run some of the pure perl
     # code there, so we add it anyway. When needed, stubs can be put
     # into $1/lib/perl5/site_perl/cross_perl/@version@
-    addToSearchPath PERL5LIB $1/lib/perl5/site_perl/@version@/@runtimeArch@
+    appendToSearchPath PERL5LIB $1/lib/perl5/site_perl/@version@/@runtimeArch@
 }
 
 addEnvHooks "$hostOffset" addPerlLibPath
diff --git a/pkgs/development/interpreters/perl/setup-hook.sh b/pkgs/development/interpreters/perl/setup-hook.sh
index 7909412806c8..b9afb257e53a 100644
--- a/pkgs/development/interpreters/perl/setup-hook.sh
+++ b/pkgs/development/interpreters/perl/setup-hook.sh
@@ -1,5 +1,5 @@
 addPerlLibPath () {
-    addToSearchPath PERL5LIB $1/lib/perl5/site_perl
+    appendToSearchPath PERL5LIB $1/lib/perl5/site_perl
 }
 
 addEnvHooks "$hostOffset" addPerlLibPath
diff --git a/pkgs/development/interpreters/python/setup-hook.sh b/pkgs/development/interpreters/python/setup-hook.sh
index 523df5762fad..8eb734fe9973 100644
--- a/pkgs/development/interpreters/python/setup-hook.sh
+++ b/pkgs/development/interpreters/python/setup-hook.sh
@@ -1,5 +1,5 @@
 addPythonPath() {
-    addToSearchPathWithCustomDelimiter : PYTHONPATH $1/@sitePackages@
+    appendToSearchPathWithCustomDelimiter : PYTHONPATH $1/@sitePackages@
 }
 
 toPythonPath() {
diff --git a/pkgs/development/interpreters/python/wrap.sh b/pkgs/development/interpreters/python/wrap.sh
index f10ba003432b..8b47f08f645c 100644
--- a/pkgs/development/interpreters/python/wrap.sh
+++ b/pkgs/development/interpreters/python/wrap.sh
@@ -17,7 +17,7 @@ buildPythonPath() {
     program_PYTHONPATH=
     program_PATH=
     pythonPathsSeen["@pythonHost@"]=1
-    addToSearchPath program_PATH @pythonHost@/bin
+    appendToSearchPath program_PATH @pythonHost@/bin
     for path in $pythonPath; do
         _addToPythonPath $path
     done
@@ -107,10 +107,10 @@ _addToPythonPath() {
     # Stop if we've already visited here.
     if [ -n "${pythonPathsSeen[$dir]}" ]; then return; fi
     pythonPathsSeen[$dir]=1
-    # addToSearchPath is defined in stdenv/generic/setup.sh. It will have
+    # appendToSearchPath is defined in stdenv/generic/setup.sh. It will have
     # the effect of calling `export program_X=$dir/...:$program_X`.
-    addToSearchPath program_PYTHONPATH $dir/@sitePackages@
-    addToSearchPath program_PATH $dir/bin
+    appendToSearchPath program_PYTHONPATH $dir/@sitePackages@
+    appendToSearchPath program_PATH $dir/bin
 
     # Inspect the propagated inputs (if they exist) and recur on them.
     local prop="$dir/nix-support/propagated-build-inputs"
diff --git a/pkgs/development/interpreters/racket/default.nix b/pkgs/development/interpreters/racket/default.nix
index 45ee63f0ec7e..92fe5b45fa8c 100644
--- a/pkgs/development/interpreters/racket/default.nix
+++ b/pkgs/development/interpreters/racket/default.nix
@@ -80,7 +80,7 @@ minimal.overrideAttrs (
       */
       ''
         for lib_path in ${libPaths}; do
-            addToSearchPath ${libPathsVar} $lib_path
+            appendToSearchPath ${libPathsVar} $lib_path
         done
       ''
       # Fixes Fontconfig errors
diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 78665913fdd7..01d42c6ad897 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -327,12 +327,12 @@ let
               mkdir -p $out/nix-support
               cat > $out/nix-support/setup-hook <<EOF
               addGemPath() {
-                addToSearchPath GEM_PATH \$1/${finalAttrs.passthru.gemPath}
+                appendToSearchPath GEM_PATH \$1/${finalAttrs.passthru.gemPath}
               }
               addRubyLibPath() {
-                addToSearchPath RUBYLIB \$1/lib/ruby/site_ruby
-                addToSearchPath RUBYLIB \$1/lib/ruby/site_ruby/${ver.libDir}
-                addToSearchPath RUBYLIB \$1/lib/ruby/site_ruby/${ver.libDir}/${stdenv.hostPlatform.system}
+                appendToSearchPath RUBYLIB \$1/lib/ruby/site_ruby
+                appendToSearchPath RUBYLIB \$1/lib/ruby/site_ruby/${ver.libDir}
+                appendToSearchPath RUBYLIB \$1/lib/ruby/site_ruby/${ver.libDir}/${stdenv.hostPlatform.system}
               }
 
               addEnvHooks "$hostOffset" addGemPath
diff --git a/pkgs/development/libraries/gettext/gettext-setup-hook.sh b/pkgs/development/libraries/gettext/gettext-setup-hook.sh
index 5cc9655a89bc..3c4b735225bf 100644
--- a/pkgs/development/libraries/gettext/gettext-setup-hook.sh
+++ b/pkgs/development/libraries/gettext/gettext-setup-hook.sh
@@ -2,7 +2,7 @@ gettextDataDirsHook() {
     # See pkgs/build-support/setup-hooks/role.bash
     getHostRoleEnvHook
     if [ -d "$1/share/gettext" ]; then
-        addToSearchPath "GETTEXTDATADIRS${role_post}" "$1/share/gettext"
+        appendToSearchPath "GETTEXTDATADIRS${role_post}" "$1/share/gettext"
     fi
 }
 
diff --git a/pkgs/development/libraries/gobject-introspection/setup-hook.sh b/pkgs/development/libraries/gobject-introspection/setup-hook.sh
index ee048867a278..ebabbacd032a 100644
--- a/pkgs/development/libraries/gobject-introspection/setup-hook.sh
+++ b/pkgs/development/libraries/gobject-introspection/setup-hook.sh
@@ -1,12 +1,12 @@
 make_gobject_introspection_find_gir_files() {
     # required for .typelib files, eg mypaint git version
     if [ -d "$1/lib/girepository-1.0" ]; then
-      addToSearchPath GI_TYPELIB_PATH $1/lib/girepository-1.0
+      appendToSearchPath GI_TYPELIB_PATH $1/lib/girepository-1.0
     fi
 
     # XDG_DATA_DIRS: required for finding .gir files
     if [ -d "$1/share/gir-1.0" ]; then
-      addToSearchPath XDG_DATA_DIRS $1/share
+      appendToSearchPath XDG_DATA_DIRS $1/share
     fi
 }
 
@@ -14,7 +14,7 @@ addEnvHooks "$targetOffset" make_gobject_introspection_find_gir_files
 
 giDiscoverSelf() {
     if [ -d "$prefix/lib/girepository-1.0" ]; then
-      addToSearchPath GI_TYPELIB_PATH $prefix/lib/girepository-1.0
+      appendToSearchPath GI_TYPELIB_PATH $prefix/lib/girepository-1.0
     fi
 }
 
diff --git a/pkgs/development/libraries/gstreamer/core/setup-hook.sh b/pkgs/development/libraries/gstreamer/core/setup-hook.sh
index 43d839eac7a7..096fc1f36174 100644
--- a/pkgs/development/libraries/gstreamer/core/setup-hook.sh
+++ b/pkgs/development/libraries/gstreamer/core/setup-hook.sh
@@ -1,7 +1,7 @@
 addGstreamer1LibPath () {
     if test -d "$1/lib/gstreamer-1.0"
     then
-        addToSearchPath GST_PLUGIN_SYSTEM_PATH_1_0 "$1/lib/gstreamer-1.0"
+        appendToSearchPath GST_PLUGIN_SYSTEM_PATH_1_0 "$1/lib/gstreamer-1.0"
     fi
 }
 
diff --git a/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/setup-hook.sh b/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/setup-hook.sh
index 853a163fab98..8a95b9c18e24 100644
--- a/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/setup-hook.sh
+++ b/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/setup-hook.sh
@@ -5,8 +5,8 @@ ecmCMakeFlags() {
 preConfigureHooks+=(ecmCMakeFlags)
 
 ecmEnvHook() {
-    addToSearchPath XDG_DATA_DIRS "$1/share"
-    addToSearchPath XDG_CONFIG_DIRS "$1/etc/xdg"
+    appendToSearchPath XDG_DATA_DIRS "$1/share"
+    appendToSearchPath XDG_CONFIG_DIRS "$1/etc/xdg"
 }
 addEnvHooks "$targetOffset" ecmEnvHook
 
diff --git a/pkgs/development/libraries/malcontent/default.nix b/pkgs/development/libraries/malcontent/default.nix
index 3f5270ce75a4..0b09203ba0df 100644
--- a/pkgs/development/libraries/malcontent/default.nix
+++ b/pkgs/development/libraries/malcontent/default.nix
@@ -81,7 +81,7 @@ stdenv.mkDerivation rec {
     # `giDiscoverSelf` only picks up paths in `out` output.
     # This needs to be in `postInstall` so that it runs before
     # `gappsWrapperArgsHook` that runs as one of `preFixupPhases`.
-    addToSearchPath GI_TYPELIB_PATH "$lib/lib/girepository-1.0"
+    appendToSearchPath GI_TYPELIB_PATH "$lib/lib/girepository-1.0"
   '';
 
   passthru = {
diff --git a/pkgs/development/libraries/physics/lhapdf/pdfset-hook.sh b/pkgs/development/libraries/physics/lhapdf/pdfset-hook.sh
index c499d370d866..3f3bc3b7aecd 100644
--- a/pkgs/development/libraries/physics/lhapdf/pdfset-hook.sh
+++ b/pkgs/development/libraries/physics/lhapdf/pdfset-hook.sh
@@ -1,5 +1,5 @@
 @name@ () {
-  addToSearchPath LHAPDF_DATA_PATH "@out@"
+  appendToSearchPath LHAPDF_DATA_PATH "@out@"
 }
 
 postHooks+=(@name@)
diff --git a/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
index 44e48db7dad8..66c870286f62 100644
--- a/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
+++ b/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
@@ -89,7 +89,7 @@ else # Only set up Qt once.
     appendToVar prePhases qtPreHook
 
     addQtModulePrefix() {
-        addToSearchPath QT_ADDITIONAL_PACKAGES_PREFIX_PATH $1
+        appendToSearchPath QT_ADDITIONAL_PACKAGES_PREFIX_PATH $1
     }
     addEnvHooks "$hostOffset" addQtModulePrefix
 
diff --git a/pkgs/development/lisp-modules/setup-hook.sh b/pkgs/development/lisp-modules/setup-hook.sh
index 6beb96231b21..9ebd7b2e0663 100644
--- a/pkgs/development/lisp-modules/setup-hook.sh
+++ b/pkgs/development/lisp-modules/setup-hook.sh
@@ -34,10 +34,10 @@ _addToAsdfPath ()  {
         while read file; do
             case "${file##*.}" in
                 jar) addFileToSearchPath "CLASSPATH" "$file" ;;
-                class) addToSearchPath "CLASSPATH" "${file%/*}" ;;
-                so) addToSearchPath "LD_LIBRARY_PATH" "${file%/*}" ;;
-                dylib) addToSearchPath "DYLD_LIBRARY_PATH" "${file%/*}" ;;
-                asd) addToSearchPath "CL_SOURCE_REGISTRY" "$path//" ;;
+                class) appendToSearchPath "CLASSPATH" "${file%/*}" ;;
+                so) appendToSearchPath "LD_LIBRARY_PATH" "${file%/*}" ;;
+                dylib) appendToSearchPath "DYLD_LIBRARY_PATH" "${file%/*}" ;;
+                asd) appendToSearchPath "CL_SOURCE_REGISTRY" "$path//" ;;
             esac
         done < <(find "$path" -type f,l -name '*.asd' -o -name '*.jar' \
                       -o -name '*.class' -o -name '*.so' -o -name '*.dylib')
diff --git a/pkgs/development/ocaml-modules/eliom/setup-hook.sh b/pkgs/development/ocaml-modules/eliom/setup-hook.sh
index 9868ab93f791..bf3b86b869f5 100644
--- a/pkgs/development/ocaml-modules/eliom/setup-hook.sh
+++ b/pkgs/development/ocaml-modules/eliom/setup-hook.sh
@@ -1,5 +1,5 @@
 addOcsigenDistilleryTemplate() {
-    addToSearchPathWithCustomDelimiter : ELIOM_DISTILLERY_PATH $1/eliom-distillery-templates
+    appendToSearchPathWithCustomDelimiter : ELIOM_DISTILLERY_PATH $1/eliom-distillery-templates
 }
 
 addEnvHooks "$hostOffset" addOcsigenDistilleryTemplate
diff --git a/pkgs/development/python-modules/gpuctypes/default.nix b/pkgs/development/python-modules/gpuctypes/default.nix
index 9b3bb75434f9..7fa6660a5932 100644
--- a/pkgs/development/python-modules/gpuctypes/default.nix
+++ b/pkgs/development/python-modules/gpuctypes/default.nix
@@ -105,7 +105,7 @@ buildPythonPackage rec {
   };
 
   preCheck = lib.optionalString (cudaSupport && !testCudaRuntime) ''
-    addToSearchPath LD_LIBRARY_PATH ${lib.getLib cudaPackages.cuda_cudart}/lib/stubs
+    appendToSearchPath LD_LIBRARY_PATH ${lib.getLib cudaPackages.cuda_cudart}/lib/stubs
   '';
 
   # If neither rocmSupport or cudaSupport is enabled, no tests are selected
diff --git a/pkgs/development/ruby-modules/gem/gem-post-build.rb b/pkgs/development/ruby-modules/gem/gem-post-build.rb
index b754f9459861..62ce2a8f5568 100644
--- a/pkgs/development/ruby-modules/gem/gem-post-build.rb
+++ b/pkgs/development/ruby-modules/gem/gem-post-build.rb
@@ -45,9 +45,9 @@ end
 
 # add this gem to the GEM_PATH for dependencies
 File.open("#{out}/nix-support/setup-hook", "a") do |f|
-  f.puts("addToSearchPath GEM_PATH #{gem_home}")
+  f.puts("appendToSearchPath GEM_PATH #{gem_home}")
   spec.require_paths.each do |dir|
-    f.puts("addToSearchPath RUBYLIB #{install_path}/#{dir}")
+    f.puts("appendToSearchPath RUBYLIB #{install_path}/#{dir}")
   end
 end
 
diff --git a/pkgs/development/ruby-modules/gem/nix-bundle-install.rb b/pkgs/development/ruby-modules/gem/nix-bundle-install.rb
index b0be71102c38..2b3c2e05ab3f 100644
--- a/pkgs/development/ruby-modules/gem/nix-bundle-install.rb
+++ b/pkgs/development/ruby-modules/gem/nix-bundle-install.rb
@@ -175,7 +175,7 @@ end
 if type == "git"
   File.open("#{out}/nix-support/setup-hook", "a") do |f|
     spec.require_paths.each do |dir|
-      f.puts("addToSearchPath RUBYLIB #{source.install_path}/#{dir}")
+      f.puts("appendToSearchPath RUBYLIB #{source.install_path}/#{dir}")
     end
   end
 end
diff --git a/pkgs/development/tools/misc/automake/setup-hook.sh b/pkgs/development/tools/misc/automake/setup-hook.sh
index 292632b7cbce..512aca77a8fc 100644
--- a/pkgs/development/tools/misc/automake/setup-hook.sh
+++ b/pkgs/development/tools/misc/automake/setup-hook.sh
@@ -1,5 +1,5 @@
 addAclocals () {
-    addToSearchPathWithCustomDelimiter : ACLOCAL_PATH $1/share/aclocal
+    appendToSearchPathWithCustomDelimiter : ACLOCAL_PATH $1/share/aclocal
 }
 
 addEnvHooks "$hostOffset" addAclocals
diff --git a/pkgs/development/web/nodejs/setup-hook.sh b/pkgs/development/web/nodejs/setup-hook.sh
index 878e0693a1e6..4fecd856b2fb 100644
--- a/pkgs/development/web/nodejs/setup-hook.sh
+++ b/pkgs/development/web/nodejs/setup-hook.sh
@@ -1,5 +1,5 @@
 addNodePath () {
-    addToSearchPath NODE_PATH "$1/lib/node_modules"
+    appendToSearchPath NODE_PATH "$1/lib/node_modules"
 }
 
 addEnvHooks "$hostOffset" addNodePath
diff --git a/pkgs/kde/frameworks/extra-cmake-modules/ecm-hook.sh b/pkgs/kde/frameworks/extra-cmake-modules/ecm-hook.sh
index 85ba59faf8df..d8c1f51d6eba 100644
--- a/pkgs/kde/frameworks/extra-cmake-modules/ecm-hook.sh
+++ b/pkgs/kde/frameworks/extra-cmake-modules/ecm-hook.sh
@@ -3,8 +3,8 @@
 # shellcheck disable=SC2164
 
 ecmEnvHook() {
-    addToSearchPath XDG_DATA_DIRS "$1/share"
-    addToSearchPath XDG_CONFIG_DIRS "$1/etc/xdg"
+    appendToSearchPath XDG_DATA_DIRS "$1/share"
+    appendToSearchPath XDG_CONFIG_DIRS "$1/etc/xdg"
 }
 addEnvHooks "$hostOffset" ecmEnvHook
 
diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 958fc54f277f..89a905448d42 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -340,18 +340,22 @@ trap "exitHandler" EXIT
 # Helper functions.
 
 
-addToSearchPathWithCustomDelimiter() {
-    local delimiter="$1"
-    local varName="$2"
-    local dir="$3"
-    if [[ -d "$dir" && "${!varName:+${delimiter}${!varName}${delimiter}}" \
+appendToSearchPathWithCustomDelimiter() {
+    if (($# != 3)); then
+        nixErrorLog "wrong number of arguments (expected 3 but got $#)"
+        exit 1
+    fi
+    local -r delimiter="$1"
+    local -nr varName="$2"
+    local -r dir="$3"
+    if [[ -d "$dir" && "${varName:+${delimiter}${varName}${delimiter}}" \
           != *"${delimiter}${dir}${delimiter}"* ]]; then
-        export "${varName}=${!varName:+${!varName}${delimiter}}${dir}"
+        export "${!varName}=${varName:+${varName}${delimiter}}${dir}"
     fi
 }
 
-addToSearchPath() {
-    addToSearchPathWithCustomDelimiter ":" "$@"
+appendToSearchPath() {
+    appendToSearchPathWithCustomDelimiter ":" "$@"
 }
 
 # Prepend elements to variable "$1", which may come from an attr.
@@ -607,13 +611,13 @@ PATH=
 HOST_PATH=
 for i in $initialPath; do
     if [ "$i" = / ]; then i=; fi
-    addToSearchPath PATH "$i/bin"
+    appendToSearchPath PATH "$i/bin"
 
     # For backward compatibility, we add initial path to HOST_PATH so
     # it can be used in auto patch-shebangs. Unfortunately this will
     # not work with cross compilation.
     if [ -z "${strictDeps-}" ]; then
-        addToSearchPath HOST_PATH "$i/bin"
+        appendToSearchPath HOST_PATH "$i/bin"
     fi
 done
 
@@ -858,15 +862,15 @@ activatePackage() {
     #
     # TODO(@Ericson2314): Don't special-case native compilation
     if [[ -z "${strictDeps-}" || "$hostOffset" -le -1 ]]; then
-        addToSearchPath _PATH "$pkg/bin"
+        appendToSearchPath _PATH "$pkg/bin"
     fi
 
     if (( hostOffset <= -1 )); then
-        addToSearchPath _XDG_DATA_DIRS "$pkg/share"
+        appendToSearchPath _XDG_DATA_DIRS "$pkg/share"
     fi
 
     if [[ "$hostOffset" -eq 0 && -d "$pkg/bin" ]]; then
-        addToSearchPath _HOST_PATH "$pkg/bin"
+        appendToSearchPath _HOST_PATH "$pkg/bin"
     fi
 
     if [[ -f "$pkg/nix-support/setup-hook" ]]; then
diff --git a/pkgs/tools/package-management/akku/setup-hook.sh b/pkgs/tools/package-management/akku/setup-hook.sh
index 0309475bb8ce..72cbe5aac106 100755
--- a/pkgs/tools/package-management/akku/setup-hook.sh
+++ b/pkgs/tools/package-management/akku/setup-hook.sh
@@ -19,7 +19,7 @@ GAUCHE_LOAD_PATH
 '
 
 addToAkkuEnv () {
-    adder="addToSearchPath"
+    adder="appendToSearchPath"
     for env_var in $scheme_vars; do
         $adder $env_var "$1/lib/scheme-libs"
     done
