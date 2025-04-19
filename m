From: "s3igo" <85787242+s3igo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pet: add bash and fish shell completions
Date: Sat, 19 Apr 2025 05:04:36 +0000
Message-ID: <399954.patch.6021a59e081e@nixpkgs.nixlore.dev>
In-Reply-To: <399954@nixpkgs.nixlore.dev>
References: <399954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399954/commits/6021a59e081e9530ad1b99d186336b40b1e06767
X-GitHub-Login: s3igo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pet/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pe/pet/package.nix b/pkgs/by-name/pe/pet/package.nix
index f702dda7b191..8686474eea0c 100644
--- a/pkgs/by-name/pe/pet/package.nix
+++ b/pkgs/by-name/pe/pet/package.nix
@@ -1,8 +1,10 @@
 {
+  lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
-  lib,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule rec {
@@ -30,11 +32,14 @@ buildGoModule rec {
 
   nativeBuildInputs = [
     installShellFiles
+    writableTmpDirAsHomeHook
   ];
 
-  postInstall = ''
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd pet \
-      --zsh ./misc/completions/zsh/_pet
+      --bash <($out/bin/pet completion bash) \
+      --fish <($out/bin/pet completion fish) \
+      --zsh $src/misc/completions/zsh/_pet
   '';
 
   meta = with lib; {
