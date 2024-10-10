From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cvs: new options ___forceSSH and ___withEditor
Date: Thu, 10 Oct 2024 15:43:03 +0000
Message-ID: <347762.patch.eaaddd4141ab@nixpkgs.nixlore.dev>
In-Reply-To: <347762@nixpkgs.nixlore.dev>
References: <347762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347762/commits/eaaddd4141ab8795c75744dbb96d724587f6505d
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Joshua baker <joshuakb2@gmail.com>
---
 pkgs/by-name/cv/cvs/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cv/cvs/package.nix b/pkgs/by-name/cv/cvs/package.nix
index 35c47b44d150..742449f1d5b2 100644
--- a/pkgs/by-name/cv/cvs/package.nix
+++ b/pkgs/by-name/cv/cvs/package.nix
@@ -3,7 +3,11 @@
   fetchpatch2,
   fetchurl,
   nano,
+  openssh,
   stdenv,
+  # Boolean flags
+  ___forceSSH ? true, # Sets SSH (openssh) as the remote shell
+  ___withEditor ? true, # Sets the default editor (nano)
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -46,8 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   configureFlags = [
-    "--with-editor=${nano}/bin/nano"
-
+    (lib.withFeatureAs ___forceSSH "rsh" (lib.getExe openssh))
+    (lib.withFeatureAs ___withEditor "editor" (lib.getExe nano))
     # Required for cross-compilation.
     "cvs_cv_func_printf_ptr=yes"
   ];
