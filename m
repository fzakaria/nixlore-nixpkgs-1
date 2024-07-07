From: "novenary" <novenary@kwak.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zathuraPkgs: drop pkgs from callPackage input
Date: Sun, 07 Jul 2024 10:10:24 +0000
Message-ID: <325226.patch.94324a6d3c60@nixpkgs.nixlore.dev>
In-Reply-To: <325226@nixpkgs.nixlore.dev>
References: <325226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325226/commits/94324a6d3c6035cd5520580240bbb3680792ac99
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/zathura/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/zathura/default.nix b/pkgs/applications/misc/zathura/default.nix
index 9bc301985d9e..88241856632d 100644
--- a/pkgs/applications/misc/zathura/default.nix
+++ b/pkgs/applications/misc/zathura/default.nix
@@ -1,11 +1,13 @@
 {
   config,
-  pkgs,
   lib,
+  stdenv,
+  newScope,
+  gtk3,
   useMupdf ? true,
 }:
 
-lib.makeScope pkgs.newScope (
+lib.makeScope newScope (
   self:
   let
     callPackage = self.callPackage;
@@ -13,7 +15,7 @@ lib.makeScope pkgs.newScope (
   {
     inherit useMupdf;
 
-    gtk = pkgs.gtk3;
+    gtk = gtk3;
 
     zathura_core = callPackage ./core { };
 
