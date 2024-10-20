From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <galkowskikasper@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/19] cl-gobject-introspection: remove override - use version from quicklisp
Date: Sun, 20 Oct 2024 01:20:12 +0000
Message-ID: <349892.patch.ea8c22fd7eb9@nixpkgs.nixlore.dev>
In-Reply-To: <349892@nixpkgs.nixlore.dev>
References: <349892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349892/commits/ea8c22fd7eb942c659e6afa40decc61756a44b57
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/packages.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index fa8c65c57578..84fe35dd149b 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -54,13 +54,6 @@ let
     lispLibs = super.cl-unicode.lispLibs ++ [ self.flexi-streams ];
   };
 
-  cl-gobject-introspection = super.cl-gobject-introspection.overrideLispAttrs (o: {
-    postPatch = ''
-      substituteInPlace src/init.lisp \
-        --replace sb-ext::set-floating-point-modes sb-int:set-floating-point-modes
-    '';
-  });
-
   jzon = super.com_dot_inuoe_dot_jzon;
 
   cl-notify = build-asdf-system {
