From: "Hraban Luyat" <hraban@0brg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] sbcl: pin 2.5.2 instead of 2.5.3
Date: Mon, 31 Mar 2025 02:27:06 +0000
Message-ID: <394767.patch.a38846a4ef43@nixpkgs.nixlore.dev>
In-Reply-To: <394767@nixpkgs.nixlore.dev>
References: <394767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394767/commits/a38846a4ef430a11f4a7e8fad54b650ab6ecfbe7
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See conversation in https://github.com/NixOS/nixpkgs/pull/394767 for motivation.
---
 pkgs/development/compilers/sbcl/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix             | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
index 9973cc3fc7c6..26ff6f45891d 100644
--- a/pkgs/development/compilers/sbcl/default.nix
+++ b/pkgs/development/compilers/sbcl/default.nix
@@ -33,8 +33,8 @@ let
     };
     # By unofficial and very loose convention we keep the latest version of
     # SBCL, and the previous one in case someone quickly needs to roll back.
-    "2.5.3" = {
-      sha256 = "sha256-ih5251u3Pq7C3x7gVBqrZGyqEELHHiVqqmf3r/OrFtU=";
+    "2.5.2" = {
+      sha256 = "sha256-XcJ+un3aQz31P9dEHeixFHSoLNrBaJwfbOVfoGXWX6w=";
     };
     "2.5.4" = {
       sha256 = "sha256-XxS07ZKUKp44dZT6wAC5bbdGfpzlYTBn/8CSPfPsIHI=";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3ce3c14d514c..6cdd05f2cea5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11523,8 +11523,8 @@ with pkgs;
       "3000"
     ];
   };
-  sbcl_2_5_3 = wrapLisp {
-    pkg = callPackage ../development/compilers/sbcl { version = "2.5.3"; };
+  sbcl_2_5_2 = wrapLisp {
+    pkg = callPackage ../development/compilers/sbcl { version = "2.5.2"; };
     faslExt = "fasl";
     flags = [
       "--dynamic-space-size"
