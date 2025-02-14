From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ocamlPackages.sexp: mark broken at versions 0.15 & 0.14
Date: Fri, 14 Feb 2025 11:53:15 +0000
Message-ID: <382021.patch.ce60eeeae0b5@nixpkgs.nixlore.dev>
In-Reply-To: <382021@nixpkgs.nixlore.dev>
References: <382021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382021/commits/ce60eeeae0b54577297f290c0cc825a1a323cf33
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/janestreet/0.14.nix | 1 +
 pkgs/development/ocaml-modules/janestreet/0.15.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/janestreet/0.14.nix b/pkgs/development/ocaml-modules/janestreet/0.14.nix
index 733cd27f0a3b..df1fdaaaf74f 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.14.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.14.nix
@@ -910,6 +910,7 @@ with self;
     ];
     patches = ./sexp.patch;
     meta.description = "S-expression swiss knife";
+    meta.broken = true; # Does not build with GCC 14
   };
 
   sexp_diff_kernel = janePackage {
diff --git a/pkgs/development/ocaml-modules/janestreet/0.15.nix b/pkgs/development/ocaml-modules/janestreet/0.15.nix
index 49c28ae5381b..5c356dbd27dc 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.15.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.15.nix
@@ -1206,6 +1206,7 @@ with self;
       sexp_select
     ];
     meta.description = "S-expression swiss knife";
+    meta.broken = true; # Does not build with GCC 14
   };
 
   sexp_diff = janePackage {
