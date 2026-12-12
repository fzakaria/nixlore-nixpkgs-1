From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nikto: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:37:58 +0000
Message-ID: <601270.patch.20783f42013a@nixpkgs.nixlore.dev>
In-Reply-To: <601270@nixpkgs.nixlore.dev>
References: <601270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601270/commits/20783f42013a0cc275b983d9937f113ad8bb46db
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nikto/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ni/nikto/package.nix b/pkgs/by-name/ni/nikto/package.nix
index 0cfc01d4d111..755197c02d47 100644
--- a/pkgs/by-name/ni/nikto/package.nix
+++ b/pkgs/by-name/ni/nikto/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   perlPackages,
   makeWrapper,
   installShellFiles,
@@ -33,12 +34,15 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "check_updates()" ""
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
   nativeBuildInputs = [
     makeWrapper
     installShellFiles
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebang of utils/nikto-bulk.sh
     perlPackages.perl
     perlPackages.NetSSLeay
     perlPackages.JSON
