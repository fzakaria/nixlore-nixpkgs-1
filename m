From: "Maxime Brunet" <max@brnt.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubelogin: install shell completions
Date: Sat, 05 Oct 2024 04:25:47 +0000
Message-ID: <346587.patch.41bc2b274025@nixpkgs.nixlore.dev>
In-Reply-To: <346587@nixpkgs.nixlore.dev>
References: <346587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346587/commits/41bc2b274025a93fdea5f29c58c2d8b819e2b4f9
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/kubelogin/default.nix        | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/kubelogin/default.nix b/pkgs/applications/networking/cluster/kubelogin/default.nix
index 243495dd6a2c..529779b87708 100644
--- a/pkgs/applications/networking/cluster/kubelogin/default.nix
+++ b/pkgs/applications/networking/cluster/kubelogin/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, buildGoModule, go }:
+{ stdenv, lib, fetchFromGitHub, buildGoModule, installShellFiles, go }:
 
 buildGoModule rec {
   pname = "kubelogin";
@@ -18,6 +18,17 @@ buildGoModule rec {
     "-X main.goVersion=${lib.getVersion go}"
   ];
 
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    $out/bin/kubelogin completion bash >kubelogin.bash
+    $out/bin/kubelogin completion fish >kubelogin.fish
+    $out/bin/kubelogin completion zsh >kubelogin.zsh
+    installShellCompletion kubelogin.{bash,fish,zsh}
+  '';
+
+  __darwinAllowLocalNetworking = true;
+
   meta = with lib; {
     description = "Kubernetes credential plugin implementing Azure authentication";
     mainProgram = "kubelogin";
