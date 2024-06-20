From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <galkowskikasper@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] sbclPackages.cl-gobject-introspection: apply patch for recent SBCL
Date: Thu, 20 Jun 2024 22:48:31 +0000
Message-ID: <321363.patch.a490a01f743a@nixpkgs.nixlore.dev>
In-Reply-To: <321363@nixpkgs.nixlore.dev>
References: <321363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321363/commits/a490a01f743aacb7ce816950050c62044a20a23a
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/nix-cl.nix   | 8 ++++++--
 pkgs/development/lisp-modules/packages.nix | 7 +++++++
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/lisp-modules/nix-cl.nix b/pkgs/development/lisp-modules/nix-cl.nix
index e97cc9892830..619a6144c5de 100644
--- a/pkgs/development/lisp-modules/nix-cl.nix
+++ b/pkgs/development/lisp-modules/nix-cl.nix
@@ -220,8 +220,12 @@ let
       javaLibs = lib.optionals isJVM args.javaLibs or [];
     in {
       pname = "${args.pkg.pname}-${args.pname}";
-      src = if builtins.length (args.patches or []) > 0
-            then pkgs.applyPatches { inherit (args) src patches; }
+      src = if args?patches || args?postPatch
+            then pkgs.applyPatches {
+              inherit (args) src;
+              patches = args.patches or [];
+              postPatch = args.postPatch or "";
+            }
             else args.src;
       patches = [];
       inherit javaLibs;
diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index 2ce4fdda19a9..422b33a8aae8 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -75,6 +75,13 @@ let
     };
   };
 
+  cl-gobject-introspection = super.cl-gobject-introspection.overrideLispAttrs (o: {
+    postPatch = ''
+      substituteInPlace src/init.lisp \
+        --replace sb-ext::set-floating-point-modes sb-int:set-floating-point-modes
+    '';
+  });
+
   jzon = super.com_dot_inuoe_dot_jzon;
 
   cl-notify = build-asdf-system {
