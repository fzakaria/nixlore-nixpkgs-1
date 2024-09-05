From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbclPackages.cl-liballegro-nuklear: fix build
Date: Thu, 05 Sep 2024 16:36:01 +0000
Message-ID: <339845.patch.6bb48ed4eafb@nixpkgs.nixlore.dev>
In-Reply-To: <339845@nixpkgs.nixlore.dev>
References: <339845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339845/commits/6bb48ed4eafb33c12792ce821b2ad79dc02858ee
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- remove patch that no longer applies as upstream includes that change
---
 pkgs/development/lisp-modules/packages.nix      |  1 -
 .../cl-liballegro-nuklear-missing-dll.patch     | 17 -----------------
 2 files changed, 18 deletions(-)
 delete mode 100644 pkgs/development/lisp-modules/patches/cl-liballegro-nuklear-missing-dll.patch

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index cf7eeb44ca3b..7bada7cbd653 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -104,7 +104,6 @@ let
     nativeBuildInputs = [ pkgs.allegro5 ];
     nativeLibs = [ pkgs.allegro5 ];
     lispLibs = super.cl-liballegro-nuklear.lispLibs ++ [ self.cl-liballegro ];
-    patches = [ ./patches/cl-liballegro-nuklear-missing-dll.patch ];
   };
 
   lessp = build-asdf-system {
diff --git a/pkgs/development/lisp-modules/patches/cl-liballegro-nuklear-missing-dll.patch b/pkgs/development/lisp-modules/patches/cl-liballegro-nuklear-missing-dll.patch
deleted file mode 100644
index b5bde523eba9..000000000000
--- a/pkgs/development/lisp-modules/patches/cl-liballegro-nuklear-missing-dll.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-Fix system not loading due to:
-
-Unhandled CFFI:LOAD-FOREIGN-LIBRARY-ERROR 
-  Unable to load foreign library (LIBALLEGRO-NUKLEAR).
-  Error opening shared object "/build/source/src/liballegro_nuklear.so":
-  /build/source/src/liballegro_nuklear.so: undefined symbol: al_draw_ellipse.
---- a/cl-liballegro-nuklear.asd
-+++ b/cl-liballegro-nuklear.asd
-@@ -12,7 +12,7 @@
-   :description "CFFI wrapper for the Nuklear IM GUI library with liballegro backend, to be used with cl-liballegro."
-   :author "Andrew Kravchuk <awkravchuk@gmail.com>"
-   :license "MIT"
--  :depends-on (:cffi :cffi-libffi :trivial-features)
-+  :depends-on (:cl-liballegro :cffi :cffi-libffi :trivial-features)
-   :pathname "src"
-   :serial t
-   :components ((:makefile "Makefile")
