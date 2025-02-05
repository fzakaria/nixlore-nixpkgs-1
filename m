From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: move the setup hook from elisp build helper to emacs
Date: Wed, 05 Feb 2025 03:49:36 +0000
Message-ID: <379488.patch.67195ad54a58@nixpkgs.nixlore.dev>
In-Reply-To: <379488@nixpkgs.nixlore.dev>
References: <379488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379488/commits/67195ad54a58430b47777545b370c20aa713bee5
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hook is used to construct EMACSLOADPATH and EMACSNATIVELOADPATH
from elisp packages in buildInputs for emacs in nativeBuildInputs to
use during the build of an elisp package.  Emacs is the right place to
set this hook, which is similar to the fact that cc-wrapper[1] is the
right place to set a hook[2] constructing NIX_CFLAGS_COMPILE.

[1]: https://github.com/NixOS/nixpkgs/blob/17bfa4436fdbee1374b1797c8a9ddc8a3570cf51/pkgs/build-support/cc-wrapper/default.nix#L461
[2]: https://github.com/NixOS/nixpkgs/blob/17bfa4436fdbee1374b1797c8a9ddc8a3570cf51/pkgs/build-support/cc-wrapper/setup-hook.sh#L86
---
 .../editors/emacs/build-support/elpa.nix      |  2 --
 .../emacs/build-support/emacs-funcs.sh        | 23 -----------------
 .../editors/emacs/build-support/generic.nix   | 18 -------------
 .../editors/emacs/build-support/melpa.nix     |  2 --
 .../applications/editors/emacs/make-emacs.nix |  3 +++
 pkgs/applications/editors/emacs/setup-hook.sh | 25 +++++++++++++++++++
 6 files changed, 28 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/applications/editors/emacs/build-support/emacs-funcs.sh
 create mode 100644 pkgs/applications/editors/emacs/setup-hook.sh

diff --git a/pkgs/applications/editors/emacs/build-support/elpa.nix b/pkgs/applications/editors/emacs/build-support/elpa.nix
index 1b30a5ac898d..995ed9879387 100644
--- a/pkgs/applications/editors/emacs/build-support/elpa.nix
+++ b/pkgs/applications/editors/emacs/build-support/elpa.nix
@@ -5,7 +5,6 @@
   stdenv,
   emacs,
   texinfo,
-  writeText,
 }:
 
 let
@@ -15,7 +14,6 @@ let
       stdenv
       emacs
       texinfo
-      writeText
       ;
   };
   libBuildHelper = import ./lib-build-helper.nix;
diff --git a/pkgs/applications/editors/emacs/build-support/emacs-funcs.sh b/pkgs/applications/editors/emacs/build-support/emacs-funcs.sh
deleted file mode 100644
index b6b2a3bd374d..000000000000
--- a/pkgs/applications/editors/emacs/build-support/emacs-funcs.sh
+++ /dev/null
@@ -1,23 +0,0 @@
-addToEmacsLoadPath() {
-  local lispDir="$1"
-  if [[ -d $lispDir && ${EMACSLOADPATH-} != *"$lispDir":* ]] ; then
-    # It turns out, that the trailing : is actually required
-    # see https://www.gnu.org/software/emacs/manual/html_node/elisp/Library-Search.html
-    export EMACSLOADPATH="$lispDir:${EMACSLOADPATH-}"
-  fi
-}
-
-addToEmacsNativeLoadPath() {
-  local nativeDir="$1"
-  if [[ -d $nativeDir && ${EMACSNATIVELOADPATH-} != *"$nativeDir":* ]]; then
-    export EMACSNATIVELOADPATH="$nativeDir:${EMACSNATIVELOADPATH-}"
-  fi
-}
-
-addEmacsVars () {
-  addToEmacsLoadPath "$1/share/emacs/site-lisp"
-
-  if [ -n "${addEmacsNativeLoadPath:-}" ]; then
-    addToEmacsNativeLoadPath "$1/share/emacs/native-lisp"
-  fi
-}
diff --git a/pkgs/applications/editors/emacs/build-support/generic.nix b/pkgs/applications/editors/emacs/build-support/generic.nix
index 94f791d8f6cd..c239d2c864eb 100644
--- a/pkgs/applications/editors/emacs/build-support/generic.nix
+++ b/pkgs/applications/editors/emacs/build-support/generic.nix
@@ -5,27 +5,12 @@
   stdenv,
   emacs,
   texinfo,
-  writeText,
   ...
 }:
 
 let
   inherit (lib) optionalAttrs;
 
-  setupHook = writeText "setup-hook.sh" ''
-    source ${./emacs-funcs.sh}
-
-    if [[ ! -v emacsHookDone ]]; then
-      emacsHookDone=1
-
-      # If this is for a wrapper derivation, emacs and the dependencies are all
-      # run-time dependencies. If this is for precompiling packages into bytecode,
-      # emacs is a compile-time dependency of the package.
-      addEnvHooks "$hostOffset" addEmacsVars
-      addEnvHooks "$targetOffset" addEmacsVars
-    fi
-  '';
-
   libBuildHelper = import ./lib-build-helper.nix;
 
 in
@@ -75,8 +60,6 @@ libBuildHelper.extendMkDerivation' stdenv.mkDerivation (
     propagatedBuildInputs = finalAttrs.packageRequires ++ propagatedBuildInputs;
     propagatedUserEnvPkgs = finalAttrs.packageRequires ++ propagatedUserEnvPkgs;
 
-    setupHook = args.setupHook or setupHook;
-
     strictDeps = args.strictDeps or true;
 
     inherit turnCompilationWarningToError ignoreCompilationError;
@@ -102,7 +85,6 @@ libBuildHelper.extendMkDerivation' stdenv.mkDerivation (
         # the current package's elisp files are in the load path, otherwise
         # (require 'file-b) from file-a.el in the same package will fail.
         mkdir -p $out/share/emacs/native-lisp
-        source ${./emacs-funcs.sh}
         addEmacsVars "$out"
 
         # package-activate-all is used to activate packages.  In other builder
diff --git a/pkgs/applications/editors/emacs/build-support/melpa.nix b/pkgs/applications/editors/emacs/build-support/melpa.nix
index 6aa9d2502d76..df0cea7098ef 100644
--- a/pkgs/applications/editors/emacs/build-support/melpa.nix
+++ b/pkgs/applications/editors/emacs/build-support/melpa.nix
@@ -7,7 +7,6 @@
   fetchFromGitHub,
   emacs,
   texinfo,
-  writeText,
 }:
 
 let
@@ -17,7 +16,6 @@ let
       stdenv
       emacs
       texinfo
-      writeText
       ;
   };
   libBuildHelper = import ./lib-build-helper.nix;
diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index 775fc03b4892..6a7dbf488591 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -61,6 +61,7 @@
   texinfo,
   webkitgtk_4_0,
   wrapGAppsHook3,
+  writeText,
   zlib,
 
   # Boolean flags
@@ -508,6 +509,8 @@ mkDerivation (finalAttrs: {
     patchelf --add-needed "libXcursor.so.1" "$out/bin/emacs"
   '';
 
+  setupHook = ./setup-hook.sh;
+
   passthru = {
     inherit withNativeCompilation;
     inherit withTreeSitter;
diff --git a/pkgs/applications/editors/emacs/setup-hook.sh b/pkgs/applications/editors/emacs/setup-hook.sh
new file mode 100644
index 000000000000..15b1840de2c1
--- /dev/null
+++ b/pkgs/applications/editors/emacs/setup-hook.sh
@@ -0,0 +1,25 @@
+addToEmacsLoadPath() {
+  local lispDir="$1"
+  if [[ -d $lispDir && ${EMACSLOADPATH-} != *"$lispDir":* ]] ; then
+    # It turns out, that the trailing : is actually required
+    # see https://www.gnu.org/software/emacs/manual/html_node/elisp/Library-Search.html
+    export EMACSLOADPATH="$lispDir:${EMACSLOADPATH-}"
+  fi
+}
+
+addToEmacsNativeLoadPath() {
+  local nativeDir="$1"
+  if [[ -d $nativeDir && ${EMACSNATIVELOADPATH-} != *"$nativeDir":* ]]; then
+    export EMACSNATIVELOADPATH="$nativeDir:${EMACSNATIVELOADPATH-}"
+  fi
+}
+
+addEmacsVars () {
+  addToEmacsLoadPath "$1/share/emacs/site-lisp"
+
+  if [ -n "${addEmacsNativeLoadPath:-}" ]; then
+    addToEmacsNativeLoadPath "$1/share/emacs/native-lisp"
+  fi
+}
+
+addEnvHooks "$targetOffset" addEmacsVars
