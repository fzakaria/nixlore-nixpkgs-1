From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <galkowskikasper@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] cl-environments: remove override - use version from quicklisp
Date: Sun, 20 Oct 2024 01:20:10 +0000
Message-ID: <349892.patch.64351475a1d0@nixpkgs.nixlore.dev>
In-Reply-To: <349892@nixpkgs.nixlore.dev>
References: <349892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349892/commits/64351475a1d0cda50e6dc2e1b7ae71c700a38e4a
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/packages.nix | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index 7bada7cbd653..4f02495c3888 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -49,17 +49,6 @@ let
 
   packages = ql.overrideScope (self: super: {
 
-  cl-environments = super.cl-environments.overrideLispAttrs (old: {
-    patches = old.patches or [] ++ [
-      # Needed because SB-INT:TRULY-DYNAMIC-EXTENT has been removed since sbcl 2.3.10.
-      # The update isn't available on quicklisp yet, but we can fetch from upstream directly
-      (pkgs.fetchpatch {
-        url = "https://github.com/alex-gutev/cl-environments/commit/1bd7ecf68adeaf654616c6fb763c1239e0f2e221.patch";
-        sha256 = "sha256-i6KdthYqPlJPvxM2c2kossHYvXNhpZHl/7NzELNrOHU=";
-      })
-    ];
-  });
-
   cl-unicode = build-with-compile-into-pwd {
     inherit (super.cl-unicode) pname version src systems;
     lispLibs = super.cl-unicode.lispLibs ++ [ self.flexi-streams ];
