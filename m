From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <galkowskikasper@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] coalton: update override to use the version from quicklisp
Date: Sun, 20 Oct 2024 01:20:26 +0000
Message-ID: <349892.patch.fd3e88ed7f82@nixpkgs.nixlore.dev>
In-Reply-To: <349892@nixpkgs.nixlore.dev>
References: <349892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349892/commits/fd3e88ed7f82b7d1e81d4b1c2baaead3e5f07c9e
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/packages.nix | 31 +++++++++-------------
 1 file changed, 12 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index a1d1630937e0..32467f4ac932 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -436,32 +436,25 @@ let
     };
   });
 
-  coalton = build-asdf-system {
-    pname = "coalton";
-    version = "trunk";
-    src = pkgs.fetchFromGitHub {
-      owner = "coalton-lang";
-      repo = "coalton";
-      rev = "05111b8a59e3f7346b175ce1ec621bff588e1e1f";
-      hash = "sha256-L9o7Y3zDx9qLXGe/70c1LWEKUWsSRgBQru66mIuaCFw=";
-    };
-    lispLibs = with super; [
-      alexandria
-      eclector-concrete-syntax-tree
-      fiasco
-      float-features
-      self.fset
-      named-readtables
-      trivial-garbage
+  thih-coalton = self.coalton;
+  quil-coalton = self.coalton;
+  coalton = super.coalton.overrideLispAttrs (oa: {
+    systems = [
+      "coalton"
+      "thih-coalton"
+      "quil-coalton"
+      "thih-coalton/tests"
+      "quil-coalton/tests"
+      "coalton/tests"
     ];
+    lispLibs = oa.lispLibs ++ [ self.fiasco ];
     nativeLibs = [ pkgs.mpfr ];
-    systems = [ "coalton" "coalton/tests" ];
     meta = {
       description = "statically typed functional programming language that supercharges Common Lisp";
       homepage = "https://coalton-lang.github.io";
       license = pkgs.lib.licenses.mit;
     };
-  };
+  });
 
   });
 
