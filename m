From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <galkowskikasper@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] magicl: remove old patch - issue is fixed in quicklisp version
Date: Sun, 20 Oct 2024 01:20:14 +0000
Message-ID: <349892.patch.2ba75d9b9495@nixpkgs.nixlore.dev>
In-Reply-To: <349892@nixpkgs.nixlore.dev>
References: <349892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349892/commits/2ba75d9b949552dfe8982691344ad5ea80241b31
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/packages.nix    |  1 -
 .../magicl-dont-build-fortran-twice.patch     | 21 -------------------
 2 files changed, 22 deletions(-)
 delete mode 100644 pkgs/development/lisp-modules/patches/magicl-dont-build-fortran-twice.patch

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index b9014abe9f04..7520de0be406 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -235,7 +235,6 @@ let
     inherit (super.magicl) pname version src lispLibs;
     nativeBuildInputs = [ pkgs.gfortran ];
     nativeLibs = [ pkgs.openblas ];
-    patches = [ ./patches/magicl-dont-build-fortran-twice.patch ];
   };
 
   cl-glib = build-asdf-system {
diff --git a/pkgs/development/lisp-modules/patches/magicl-dont-build-fortran-twice.patch b/pkgs/development/lisp-modules/patches/magicl-dont-build-fortran-twice.patch
deleted file mode 100644
index f63b6949b1fd..000000000000
--- a/pkgs/development/lisp-modules/patches/magicl-dont-build-fortran-twice.patch
+++ /dev/null
@@ -1,21 +0,0 @@
---- a/magicl.asd
-+++ b/magicl.asd
-@@ -143,6 +143,7 @@
-            (shared-object (make-pathname :type #+darwin "dylib" #-darwin "so"
-                                          :name "libexpokit"
-                                          :defaults fortran-file)))
-+      (unless (probe-file (nn shared-object))
-       (uiop:run-program
-        (list "gfortran" "-fPIC" "-std=legacy"
-              "-c"
-@@ -155,7 +156,7 @@
-              (nn object-file)
-              #+darwin "-lblas"
-              #+darwin "-llapack"))
--      (delete-file object-file))))
-+      (delete-file object-file)))))
- 
- 
- (asdf:defsystem #:magicl/ext-expokit
-
-Diff finished.  Mon Oct 10 22:03:54 2022
