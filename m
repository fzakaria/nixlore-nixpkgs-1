From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jdd: remove forgotten `rec`
Date: Wed, 02 Jul 2025 08:59:51 +0000
Message-ID: <421725.patch.2b4b82dd8bf5@nixpkgs.nixlore.dev>
In-Reply-To: <421725@nixpkgs.nixlore.dev>
References: <421725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421725/commits/2b4b82dd8bf5796f413c4f182bdc0b798f7364de
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow up of https://github.com/NixOS/nixpkgs/pull/421426
---
 pkgs/by-name/jd/jdd/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/jd/jdd/package.nix b/pkgs/by-name/jd/jdd/package.nix
index 7c90fc3669b2..91578316bfee 100644
--- a/pkgs/by-name/jd/jdd/package.nix
+++ b/pkgs/by-name/jd/jdd/package.nix
@@ -5,14 +5,14 @@
   versionCheckHook,
 }:
 
-buildGoModule (finalAttrs: rec {
+buildGoModule (finalAttrs: {
   pname = "jdd";
   version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "mahyarmirrashed";
     repo = "jdd";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-uyccIqQL3uZaq0t/tEZbSf67Hr6KxcGCljE33GTs/fI=";
   };
 
@@ -20,11 +20,11 @@ buildGoModule (finalAttrs: rec {
 
   subPackages = [ "cmd/daemon" ];
 
-  ldflags = [ "-X=main.version=${version}" ];
+  ldflags = [ "-X=main.version=${finalAttrs.version}" ];
 
+  doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
-  doInstallCheck = true;
 
   postInstall = ''
     install -Dm755 $out/bin/daemon $out/bin/jdd
