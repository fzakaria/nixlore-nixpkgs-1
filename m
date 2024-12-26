From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-posh: use tag in src, do not use src in other places, add updater
Date: Thu, 26 Dec 2024 03:17:18 +0000
Message-ID: <368240.patch.61a6fbd4d758@nixpkgs.nixlore.dev>
In-Reply-To: <368240@nixpkgs.nixlore.dev>
References: <368240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368240/commits/61a6fbd4d758813431bdadbc979b796cde4c52fe
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/oh/oh-my-posh/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/oh/oh-my-posh/package.nix b/pkgs/by-name/oh/oh-my-posh/package.nix
index 1060858c04d6..88f3bd6100ac 100644
--- a/pkgs/by-name/oh/oh-my-posh/package.nix
+++ b/pkgs/by-name/oh/oh-my-posh/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  gitUpdater,
 }:
 
 buildGoModule rec {
@@ -12,13 +13,13 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "jandedobbeleer";
     repo = pname;
-    rev = "refs/tags/v${version}";
+    tag = "v${version}";
     hash = "sha256-hb5XgwBg9llX/PDX8A8hL5fJbG03nTjrvEd252k2Il0=";
   };
 
   vendorHash = "sha256-bOjIwBPxu/BfRaAcZTXf4xCGvVXnumb2++JZTx7ZG1s=";
 
-  sourceRoot = "${src.name}/src";
+  sourceRoot = "source/src";
 
   nativeBuildInputs = [
     installShellFiles
@@ -45,20 +46,22 @@ buildGoModule rec {
   postInstall = ''
     mv $out/bin/{src,oh-my-posh}
     mkdir -p $out/share/oh-my-posh
-    cp -r ${src}/themes $out/share/oh-my-posh/
+    cp -r $src/themes $out/share/oh-my-posh/
     installShellCompletion --cmd oh-my-posh \
       --bash <($out/bin/oh-my-posh completion bash) \
       --fish <($out/bin/oh-my-posh completion fish) \
       --zsh <($out/bin/oh-my-posh completion zsh)
   '';
 
-  meta = with lib; {
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = {
     description = "Prompt theme engine for any shell";
     mainProgram = "oh-my-posh";
     homepage = "https://ohmyposh.dev";
     changelog = "https://github.com/JanDeDobbeleer/oh-my-posh/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
       lucperkins
       urandom
     ];
