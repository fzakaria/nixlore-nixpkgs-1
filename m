From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] stdoutisatty: avoid superfluous use of finalAttrs
Date: Mon, 30 Sep 2024 17:40:06 +0000
Message-ID: <345558.patch.292dc38e9667@nixpkgs.nixlore.dev>
In-Reply-To: <345558@nixpkgs.nixlore.dev>
References: <345558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345558/commits/292dc38e9667410c8f56b32f5f9256db4b6556ff
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old version may lead to confusing `overrideAttrs` behaviors.
See discussions linked in the PR review comments.

Co-authored-by: Nick Cao <nickcao@nichi.co>
---
 pkgs/by-name/st/stdoutisatty/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stdoutisatty/package.nix b/pkgs/by-name/st/stdoutisatty/package.nix
index c45e87f3efe4..621364f1bd40 100644
--- a/pkgs/by-name/st/stdoutisatty/package.nix
+++ b/pkgs/by-name/st/stdoutisatty/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "lilydjwg";
-    repo = finalAttrs.pname;
+    repo = "stdoutisatty";
     rev = finalAttrs.version;
     hash = "sha256-NyVn9cxx0rY1ridNDTqe0pzcVhdLVaPCKT4hoQkQzRs=";
   };
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     updateScript = nix-update-script { };
     tests = {
-      ls-color = runCommand "${finalAttrs.pname}-ls-color" { } ''
+      ls-color = runCommand "${finalAttrs.pname}-test-ls-color" { } ''
         set -x
         mkdir somedir
         ln -s somedir somelink
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/lilydjwg/stdoutisatty";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ bryango ];
-    mainProgram = finalAttrs.pname;
+    mainProgram = "stdoutisatty";
     platforms = lib.platforms.linux;
   };
 })
