From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] git-vendor: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:16:43 +0000
Message-ID: <601255.patch.25f411baaf68@nixpkgs.nixlore.dev>
In-Reply-To: <601255@nixpkgs.nixlore.dev>
References: <601255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601255/commits/25f411baaf688a4ab6a829ebb7549dc238ed27ee
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-vendor/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-vendor/package.nix b/pkgs/by-name/gi/git-vendor/package.nix
index a4ec7901f9f0..fd63730fc2bd 100644
--- a/pkgs/by-name/gi/git-vendor/package.nix
+++ b/pkgs/by-name/gi/git-vendor/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   writeShellScriptBin,
   skawarePackages,
 }:
@@ -35,11 +36,17 @@ stdenv.mkDerivation {
     MANPREFIX = "${placeholder "man"}/share/man/man1";
   };
 
-  buildInputs = [
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
     # stubbing out a `git config` check that `make install` tries to do
     (writeShellScriptBin "git" "")
   ];
 
+  # Shebang of git-vendor
+  buildInputs = [ bashNonInteractive ];
+
   postInstall = ''
     ${
       skawarePackages.cleanPackaging.commonFileActions {
