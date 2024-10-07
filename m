From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lilipod: fix build
Date: Mon, 07 Oct 2024 08:50:11 +0000
Message-ID: <347046.patch.f492564639d6@nixpkgs.nixlore.dev>
In-Reply-To: <347046@nixpkgs.nixlore.dev>
References: <347046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347046/commits/f492564639d6f63ecbe213fe160c30e355b4fd12
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lilipod/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/lilipod/package.nix b/pkgs/by-name/li/lilipod/package.nix
index 3313f4378006..9d26c94d7bda 100644
--- a/pkgs/by-name/li/lilipod/package.nix
+++ b/pkgs/by-name/li/lilipod/package.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   installShellFiles,
   stdenv,
+  shadow,
+  util-linux,
 }:
 
 buildGoModule rec {
@@ -19,8 +21,6 @@ buildGoModule rec {
 
   vendorHash = null;
 
-  nativeBuildInputs = [ installShellFiles ];
-
   buildPhase = ''
     runHook preBuild
 
@@ -45,13 +45,6 @@ buildGoModule rec {
     runHook postInstall
   '';
 
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd lilipod \
-      --bash <($out/bin/lilipod completion bash) \
-      --fish <($out/bin/lilipod completion fish) \
-      --zsh <($out/bin/lilipod completion zsh)
-  '';
-
   meta = {
     description = "Very simple (as in few features) container and image manager";
     longDescription = ''
