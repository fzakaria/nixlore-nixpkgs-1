From: "novenary" <novenary@kwak.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zathuraPkgs: turn into scope
Date: Sun, 07 Jul 2024 10:10:22 +0000
Message-ID: <325226.patch.a0f64a2e5fd2@nixpkgs.nixlore.dev>
In-Reply-To: <325226@nixpkgs.nixlore.dev>
References: <325226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325226/commits/a0f64a2e5fd2283b361d6fe1a9b62019d997fcc5
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/zathura/default.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/misc/zathura/default.nix b/pkgs/applications/misc/zathura/default.nix
index dd8c9b143a66..1ecbcd20d270 100644
--- a/pkgs/applications/misc/zathura/default.nix
+++ b/pkgs/applications/misc/zathura/default.nix
@@ -1,13 +1,16 @@
 {
   config,
   pkgs,
+  lib,
   useMupdf ? true,
 }:
 
-let
-  callPackage = pkgs.newScope self;
-
-  self = rec {
+lib.makeScope pkgs.newScope (
+  self:
+  let
+    callPackage = self.callPackage;
+  in
+  rec {
     gtk = pkgs.gtk3;
 
     zathura_core = callPackage ./core { };
@@ -30,6 +33,5 @@ let
         (if useMupdf then zathura_pdf_mupdf else zathura_pdf_poppler)
       ];
     };
-  };
-in
-self
+  }
+)
