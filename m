From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <galkowskikasper@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] cl-glib, cl-glib.gio: use updated versions from quicklisp
Date: Sun, 20 Oct 2024 01:20:15 +0000
Message-ID: <349892.patch.a6f0fda8da49@nixpkgs.nixlore.dev>
In-Reply-To: <349892@nixpkgs.nixlore.dev>
References: <349892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349892/commits/a6f0fda8da49216603db62210d939c5937abfbcc
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the latter was renamed upstream
---
 pkgs/development/lisp-modules/packages.nix | 29 +---------------------
 1 file changed, 1 insertion(+), 28 deletions(-)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index 7520de0be406..f24f14d34187 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -237,34 +237,7 @@ let
     nativeLibs = [ pkgs.openblas ];
   };
 
-  cl-glib = build-asdf-system {
-    pname = "cl-glib";
-    version = "1.0.0";
-    src = pkgs.fetchFromGitHub {
-      owner = "bohonghuang";
-      repo = "cl-glib";
-      rev = "84b128192d6b11cf03f1150e474a23368f07edff";
-      hash = "sha256-A56Yz+W4n1rAxxZg15zfkrLMbKMEG/zsWqaX7+kx4Qg=";
-    };
-    lispLibs = with self; [
-      cl-gobject-introspection-wrapper
-      bordeaux-threads
-    ];
-  };
-
-  cl-glib_dot_gio = build-asdf-system {
-    pname = "cl-glib.gio";
-    version = "1.0.0";
-    src = pkgs.fetchFromGitHub {
-      owner = "bohonghuang";
-      repo = "cl-glib";
-      rev = "84b128192d6b11cf03f1150e474a23368f07edff";
-      hash = "sha256-A56Yz+W4n1rAxxZg15zfkrLMbKMEG/zsWqaX7+kx4Qg=";
-    };
-    lispLibs = with self; [
-      cl-gobject-introspection-wrapper
-    ];
-  };
+  cl-glib_dot_gio = throw "cl-glib_dot_gio was replaced by cl-gio";
 
   cl-gtk4 = build-asdf-system {
     pname = "cl-gtk4";
