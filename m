From: "Florian S." <florian@florianstroeger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubecolor: add shell completion support
Date: Wed, 18 Sep 2024 13:39:08 +0000
Message-ID: <342805.patch.90ab5eac63b9@nixpkgs.nixlore.dev>
In-Reply-To: <342805@nixpkgs.nixlore.dev>
References: <342805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342805/commits/90ab5eac63b916fb84f618e4a9c42f9aa3e3ac04
X-GitHub-Login: Preisschild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/kubecolor/default.nix           | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/kubecolor/default.nix b/pkgs/applications/networking/cluster/kubecolor/default.nix
index 458837486b74..5d700b663765 100644
--- a/pkgs/applications/networking/cluster/kubecolor/default.nix
+++ b/pkgs/applications/networking/cluster/kubecolor/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
 
 buildGoModule rec {
   pname = "kubecolor";
@@ -19,6 +19,14 @@ buildGoModule rec {
     "."
   ];
 
+  nativeBuildInputs = [ installShellFiles ];
+  postInstall = ''
+    installShellCompletion --cmd kubecolor \
+      --bash <($out/bin/kubecolor completion bash) \
+      --fish <($out/bin/kubecolor completion fish) \
+      --zsh <($out/bin/kubecolor completion zsh)
+  '';
+
   meta = with lib; {
     description = "Colorizes kubectl output";
     mainProgram = "kubecolor";
