From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] copywrite: modernize version check and use tag
Date: Fri, 14 Mar 2025 02:43:43 +0000
Message-ID: <389714.patch.bc45eac0f9f1@nixpkgs.nixlore.dev>
In-Reply-To: <389714@nixpkgs.nixlore.dev>
References: <389714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389714/commits/bc45eac0f9f1574f5f61cba2806da786131253ce
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/co/copywrite/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/co/copywrite/package.nix b/pkgs/by-name/co/copywrite/package.nix
index f25a3272f76c..125e3dcedc50 100644
--- a/pkgs/by-name/co/copywrite/package.nix
+++ b/pkgs/by-name/co/copywrite/package.nix
@@ -4,8 +4,7 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
-  testers,
-  copywrite,
+  versionCheckHook,
 }:
 
 let
@@ -19,7 +18,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = "copywrite";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-DmlPioaw/wMk8GoBYNG24P4J1C6h0bjVjjOuMYW6Tgo=";
   };
 
@@ -42,11 +41,8 @@ buildGoModule rec {
     installShellCompletion copywrite.{bash,zsh,fish}
   '';
 
-  passthru.tests.version = testers.testVersion {
-    package = copywrite;
-    command = "copywrite --version";
-    version = "${version}-${shortCommitHash}";
-  };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
 
   meta = {
     description = "Automate copyright headers and license files at scale";
