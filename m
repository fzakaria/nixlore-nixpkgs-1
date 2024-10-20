From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <galkowskikasper@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] dissect: remove override - use version from quicklisp
Date: Sun, 20 Oct 2024 01:20:11 +0000
Message-ID: <349892.patch.b30e7c0e65f8@nixpkgs.nixlore.dev>
In-Reply-To: <349892@nixpkgs.nixlore.dev>
References: <349892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349892/commits/b30e7c0e65f84a811039918074107a424bc2e0ef
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/packages.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index 4f02495c3888..fa8c65c57578 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -54,16 +54,6 @@ let
     lispLibs = super.cl-unicode.lispLibs ++ [ self.flexi-streams ];
   };
 
-  dissect = super.dissect.overrideAttrs {
-    version = "1.0.0-trunk";
-    src = pkgs.fetchFromGitHub {
-      owner = "Shinmera";
-      repo = "dissect";
-      rev = "a70cabcd748cf7c041196efd711e2dcca2bbbb2c";
-      hash = "sha256-WXv/jbokgKJTc47rBjvOF5npnqDlsyr8oSXIzN/7ofo=";
-    };
-  };
-
   cl-gobject-introspection = super.cl-gobject-introspection.overrideLispAttrs (o: {
     postPatch = ''
       substituteInPlace src/init.lisp \
