From: "lactose" <lactose@allthingslinux.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] emacs-macport: init at 30.1
Date: Wed, 26 Mar 2025 21:19:33 +0000
Message-ID: <393512.patch.7252edf2f5d8@nixpkgs.nixlore.dev>
In-Reply-To: <393512@nixpkgs.nixlore.dev>
References: <393512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393512/commits/7252edf2f5d87979937daca7f8d2d1d7d600c03e
X-GitHub-Login: juuyokka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs/default.nix   |  3 ++
 .../editors/emacs/macport-stdbool.patch       | 12 +++++++
 .../editors/emacs/macport30_noescape_noop.h   | 35 +++++++++++++++++++
 .../applications/editors/emacs/make-emacs.nix |  4 ++-
 pkgs/applications/editors/emacs/sources.nix   | 30 ++++++++++++----
 pkgs/top-level/all-packages.nix               |  3 +-
 6 files changed, 78 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/applications/editors/emacs/macport-stdbool.patch
 create mode 100644 pkgs/applications/editors/emacs/macport30_noescape_noop.h

diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix
index 8640d64786b3..26295df91fd6 100644
--- a/pkgs/applications/editors/emacs/default.nix
+++ b/pkgs/applications/editors/emacs/default.nix
@@ -28,6 +28,7 @@ lib.makeScope pkgs.newScope (
       inherit lib;
       inherit (pkgs)
         fetchFromBitbucket
+        fetchFromGitHub
         fetchFromSavannah
         ;
     };
@@ -49,5 +50,7 @@ lib.makeScope pkgs.newScope (
     emacs28-macport = callPackage (self.sources.emacs28-macport) inheritedArgs;
 
     emacs29-macport = callPackage (self.sources.emacs29-macport) inheritedArgs;
+
+    emacs30-macport = callPackage (self.sources.emacs30-macport) inheritedArgs;
   }
 )
diff --git a/pkgs/applications/editors/emacs/macport-stdbool.patch b/pkgs/applications/editors/emacs/macport-stdbool.patch
new file mode 100644
index 000000000000..5d3e71ed3942
--- /dev/null
+++ b/pkgs/applications/editors/emacs/macport-stdbool.patch
@@ -0,0 +1,12 @@
+diff --git a/src/conf_post.h b/src/conf_post.h
+index e3272278832..01d3bcf9a81 100644
+--- a/src/conf_post.h
++++ b/src/conf_post.h
+@@ -58,6 +58,7 @@ along with GNU Emacs.  If not, see <https://www.gnu.org/licenses/>.  */
+ #if NS_IMPL_GNUSTEP || defined __MINGW32__
+ typedef unsigned int bool_bf;
+ #else
++#include <stdbool.h> /* Clang in C mode does not automatically define bool unless you explicitly include that header */
+ typedef bool bool_bf;
+ #endif
+ 
diff --git a/pkgs/applications/editors/emacs/macport30_noescape_noop.h b/pkgs/applications/editors/emacs/macport30_noescape_noop.h
new file mode 100644
index 000000000000..66accdd04faf
--- /dev/null
+++ b/pkgs/applications/editors/emacs/macport30_noescape_noop.h
@@ -0,0 +1,35 @@
+#if __has_include("config.h")
+#include "config.h"
+#endif
+
+#ifndef NOESCAPE_NOOP_H_
+#define NOESCAPE_NOOP_H_
+
+// First, do some work to get definitions for *_WIDTH. Normally, Emacs would
+// have these defined by headers in-tree, but clang's headers clash with those.
+// Due to how include paths work, we have to include clang headers if we want to
+// mess with CoreFoundation definitions.
+#pragma push_macro("__STDC_VERSION__")
+// Make the preprocessor think that we're on C2x. The macros we want are gated
+// on it.
+#undef __STDC_VERSION__
+#define __STDC_VERSION__ 202000L
+// Include limits.h first, as stdint.h includes it.
+#include <limits.h>
+
+// XX: clang's stdint.h is shy and won't give us its defs unless it thinks it's
+// in freestanding mode.
+#undef __STDC_HOSTED__
+#include <stdint.h>
+#define __STDC_HOSTED__ 1
+
+#pragma pop_macro("__STDC_VERSION__")
+
+// Now, pull in the header that defines CF_NOESCAPE.
+#include <CoreFoundation/CFBase.h>
+
+// Redefine CF_NOESCAPE as empty.
+#undef CF_NOESCAPE
+#define CF_NOESCAPE
+
+#endif // NOESCAPE_NOOP_H_
diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index ef8a5d923822..a48b5a01b5d6 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -463,7 +463,9 @@ mkDerivation (finalAttrs: {
     // lib.optionalAttrs (variant == "macport") {
       # Fixes intermittent segfaults when compiled with LLVM >= 7.0.
       # See https://github.com/NixOS/nixpkgs/issues/127902
-      NIX_CFLAGS_COMPILE = "-include ${./macport_noescape_noop.h}";
+      NIX_CFLAGS_COMPILE = "-include ${
+        if lib.versionAtLeast version "30" then ./macport30_noescape_noop.h else ./macport_noescape_noop.h
+      }";
     };
 
   enableParallelBuilding = true;
diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
index 952d8e5aeab7..7f9d97ca4734 100644
--- a/pkgs/applications/editors/emacs/sources.nix
+++ b/pkgs/applications/editors/emacs/sources.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromBitbucket,
+  fetchFromGitHub,
   fetchFromSavannah,
 }:
 
@@ -30,13 +31,19 @@ let
               inherit rev hash;
             }
           );
-          "macport" = (
-            fetchFromBitbucket {
-              owner = "mituharu";
-              repo = "emacs-mac";
-              inherit rev hash;
-            }
-          );
+          "macport" =
+            if lib.versionAtLeast version "30" then
+              (fetchFromGitHub {
+                owner = "jdtsmith";
+                repo = "emacs-mac";
+                inherit rev hash;
+              })
+            else
+              (fetchFromBitbucket {
+                owner = "mituharu";
+                repo = "emacs-mac";
+                inherit rev hash;
+              });
         }
         .${variant};
 
@@ -157,4 +164,13 @@ in
     rev = "emacs-29.1-mac-10.0";
     hash = "sha256-TE829qJdPjeOQ+kD0SfyO8d5YpJjBge/g+nScwj+XVU=";
   });
+
+  emacs30-macport = import ./make-emacs.nix (mkArgs {
+    pname = "emacs-mac";
+    version = "30.1.50";
+    variant = "macport";
+    rev = "a50f20585960d92510fb62c95cb12606218a2081";
+    hash = "sha256-Ap4ZBb9NYIbwLroOoqvpQU/hjhaJJDB+3/1V0Q2c6aA=";
+    patches = _: [ ./macport-stdbool.patch ];
+  });
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 01cee5c744ab..22ac851f4e66 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14199,9 +14199,10 @@ with pkgs;
 
     emacs28-macport
     emacs29-macport
+    emacs30-macport
     ;
 
-  emacs-macport = emacs29-macport;
+  emacs-macport = emacs30-macport;
   emacs = emacs30;
   emacs-gtk = emacs30-gtk3;
   emacs-nox = emacs30-nox;
