From: "lactose" <lactose@allthingslinux.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] emacs{28,29}-macport: remove
Date: Wed, 26 Mar 2025 21:19:34 +0000
Message-ID: <393512.patch.dac423f2f6eb@nixpkgs.nixlore.dev>
In-Reply-To: <393512@nixpkgs.nixlore.dev>
References: <393512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393512/commits/dac423f2f6eb236c519a3c21ab8e7538bf021616
X-GitHub-Login: juuyokka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reflecting the removal of Linux packages in cd0ef8b
---
 pkgs/applications/editors/emacs/default.nix   |  4 --
 .../editors/emacs/macport30_noescape_noop.h   | 35 ------------
 .../editors/emacs/macport_noescape_noop.h     |  4 ++
 .../applications/editors/emacs/make-emacs.nix |  4 +-
 pkgs/applications/editors/emacs/sources.nix   | 57 +++----------------
 pkgs/top-level/aliases.nix                    |  2 +
 pkgs/top-level/all-packages.nix               |  2 -
 7 files changed, 14 insertions(+), 94 deletions(-)
 delete mode 100644 pkgs/applications/editors/emacs/macport30_noescape_noop.h

diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix
index 26295df91fd6..2f25212a9f55 100644
--- a/pkgs/applications/editors/emacs/default.nix
+++ b/pkgs/applications/editors/emacs/default.nix
@@ -47,10 +47,6 @@ lib.makeScope pkgs.newScope (
       withPgtk = true;
     };
 
-    emacs28-macport = callPackage (self.sources.emacs28-macport) inheritedArgs;
-
-    emacs29-macport = callPackage (self.sources.emacs29-macport) inheritedArgs;
-
     emacs30-macport = callPackage (self.sources.emacs30-macport) inheritedArgs;
   }
 )
diff --git a/pkgs/applications/editors/emacs/macport30_noescape_noop.h b/pkgs/applications/editors/emacs/macport30_noescape_noop.h
deleted file mode 100644
index 66accdd04faf..000000000000
--- a/pkgs/applications/editors/emacs/macport30_noescape_noop.h
+++ /dev/null
@@ -1,35 +0,0 @@
-#if __has_include("config.h")
-#include "config.h"
-#endif
-
-#ifndef NOESCAPE_NOOP_H_
-#define NOESCAPE_NOOP_H_
-
-// First, do some work to get definitions for *_WIDTH. Normally, Emacs would
-// have these defined by headers in-tree, but clang's headers clash with those.
-// Due to how include paths work, we have to include clang headers if we want to
-// mess with CoreFoundation definitions.
-#pragma push_macro("__STDC_VERSION__")
-// Make the preprocessor think that we're on C2x. The macros we want are gated
-// on it.
-#undef __STDC_VERSION__
-#define __STDC_VERSION__ 202000L
-// Include limits.h first, as stdint.h includes it.
-#include <limits.h>
-
-// XX: clang's stdint.h is shy and won't give us its defs unless it thinks it's
-// in freestanding mode.
-#undef __STDC_HOSTED__
-#include <stdint.h>
-#define __STDC_HOSTED__ 1
-
-#pragma pop_macro("__STDC_VERSION__")
-
-// Now, pull in the header that defines CF_NOESCAPE.
-#include <CoreFoundation/CFBase.h>
-
-// Redefine CF_NOESCAPE as empty.
-#undef CF_NOESCAPE
-#define CF_NOESCAPE
-
-#endif // NOESCAPE_NOOP_H_
diff --git a/pkgs/applications/editors/emacs/macport_noescape_noop.h b/pkgs/applications/editors/emacs/macport_noescape_noop.h
index 64c65bd90f88..66accdd04faf 100644
--- a/pkgs/applications/editors/emacs/macport_noescape_noop.h
+++ b/pkgs/applications/editors/emacs/macport_noescape_noop.h
@@ -1,3 +1,7 @@
+#if __has_include("config.h")
+#include "config.h"
+#endif
+
 #ifndef NOESCAPE_NOOP_H_
 #define NOESCAPE_NOOP_H_
 
diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index a48b5a01b5d6..ef8a5d923822 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -463,9 +463,7 @@ mkDerivation (finalAttrs: {
     // lib.optionalAttrs (variant == "macport") {
       # Fixes intermittent segfaults when compiled with LLVM >= 7.0.
       # See https://github.com/NixOS/nixpkgs/issues/127902
-      NIX_CFLAGS_COMPILE = "-include ${
-        if lib.versionAtLeast version "30" then ./macport30_noescape_noop.h else ./macport_noescape_noop.h
-      }";
+      NIX_CFLAGS_COMPILE = "-include ${./macport_noescape_noop.h}";
     };
 
   enableParallelBuilding = true;
diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
index 7f9d97ca4734..b13971fb4d26 100644
--- a/pkgs/applications/editors/emacs/sources.nix
+++ b/pkgs/applications/editors/emacs/sources.nix
@@ -31,19 +31,13 @@ let
               inherit rev hash;
             }
           );
-          "macport" =
-            if lib.versionAtLeast version "30" then
-              (fetchFromGitHub {
-                owner = "jdtsmith";
-                repo = "emacs-mac";
-                inherit rev hash;
-              })
-            else
-              (fetchFromBitbucket {
-                owner = "mituharu";
-                repo = "emacs-mac";
-                inherit rev hash;
-              });
+          "macport" = (
+            fetchFromGitHub {
+              owner = "jdtsmith";
+              repo = "emacs-mac";
+              inherit rev hash;
+            }
+          );
         }
         .${variant};
 
@@ -128,43 +122,6 @@ in
     ];
   });
 
-  emacs28-macport = import ./make-emacs.nix (mkArgs {
-    pname = "emacs-mac";
-    version = "28.2";
-    variant = "macport";
-    rev = "emacs-28.2-mac-9.1";
-    hash = "sha256-Ne2jQ2nVLNiQmnkkOXVc5AkLVkTpm8pFC7VNY2gQjPE=";
-    patches = fetchpatch: [
-      # CVE-2022-45939
-      (fetchpatch {
-        url = "https://git.savannah.gnu.org/cgit/emacs.git/patch/?id=d48bb4874bc6cd3e69c7a15fc3c91cc141025c51";
-        hash = "sha256-TiBQkexn/eb6+IqJNDqR/Rn7S7LVdHmL/21A5tGsyJs=";
-      })
-
-      # https://lists.gnu.org/archive/html/emacs-devel/2024-03/msg00611.html
-      (fetchpatch {
-        url = "https://gitweb.gentoo.org/proj/emacs-patches.git/plain/emacs/28.2/10_all_org-macro-eval.patch?id=af40e12cb742510e5d40a06ffc6dfca97e340dd6";
-        hash = "sha256-OdGt4e9JGjWJPkfJhbYsmQQc6jart4BH5aIKPIbWKFs=";
-      })
-      (fetchpatch {
-        url = "https://gitweb.gentoo.org/proj/emacs-patches.git/plain/emacs/28.2/11_all_untrusted-content.patch?id=af40e12cb742510e5d40a06ffc6dfca97e340dd6";
-        hash = "sha256-wa2bsnCt5yFx0+RAFZGBPI+OoKkbrfkkMer/KBEc/wA=";
-      })
-      (fetchpatch {
-        url = "https://gitweb.gentoo.org/proj/emacs-patches.git/plain/emacs/28.2/12_all_org-remote-unsafe.patch?id=af40e12cb742510e5d40a06ffc6dfca97e340dd6";
-        hash = "sha256-b6WU1o3PfDV/6BTPfPNUFny6oERJCNsDrvflxX3Yvek=";
-      })
-    ];
-  });
-
-  emacs29-macport = import ./make-emacs.nix (mkArgs {
-    pname = "emacs-mac";
-    version = "29.1";
-    variant = "macport";
-    rev = "emacs-29.1-mac-10.0";
-    hash = "sha256-TE829qJdPjeOQ+kD0SfyO8d5YpJjBge/g+nScwj+XVU=";
-  });
-
   emacs30-macport = import ./make-emacs.nix (mkArgs {
     pname = "emacs-mac";
     version = "30.1.50";
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7808fc468fef..7446f09c4d3b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -552,6 +552,8 @@ mapAliases {
   emacs29-gtk3 = throw "Emacs 29 is removed due to CVEs which are fixed in Emacs 30"; # Added 2025-03-03
   emacs29-nox = throw "Emacs 29 is removed due to CVEs which are fixed in Emacs 30"; # Added 2025-03-03
   emacs29-pgtk = throw "Emacs 29 is removed due to CVEs which are fixed in Emacs 30"; # Added 2025-03-03
+  emacs28-macport = throw "Emacs 28 is removed due to CVEs which are fixed in Emacs 30"; # Added 2025-04-02
+  emacs29-macport = throw "Emacs 29 is removed due to CVEs which are fixed in Emacs 30"; # Added 2025-04-02
   emacsMacport = emacs-macport; # Added 2023-08-10
   emacsNativeComp = emacs; # Added 2022-06-08
   emacsWithPackages = throw "'emacsWithPackages' has been renamed to/replaced by 'emacs.pkgs.withPackages'"; # Converted to throw 2024-10-17
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 22ac851f4e66..21fc7268d665 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14197,8 +14197,6 @@ with pkgs;
     emacs30-nox
     emacs30-pgtk
 
-    emacs28-macport
-    emacs29-macport
     emacs30-macport
     ;
 
