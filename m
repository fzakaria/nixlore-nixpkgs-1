From: "mathis" <mathis.guilbaud@avisto.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubecm: refactor
Date: Mon, 14 Apr 2025 07:48:09 +0000
Message-ID: <398508.patch.688191807222@nixpkgs.nixlore.dev>
In-Reply-To: <398508@nixpkgs.nixlore.dev>
References: <398508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398508/commits/688191807222c8db438077c2b2dcb47e5236ae43
X-GitHub-Login: Sail0rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubecm/package.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ku/kubecm/package.nix b/pkgs/by-name/ku/kubecm/package.nix
index 476ed8e114f2..457cc2db1ff9 100644
--- a/pkgs/by-name/ku/kubecm/package.nix
+++ b/pkgs/by-name/ku/kubecm/package.nix
@@ -2,6 +2,8 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  installShellFiles,
+  stdenv,
 }:
 
 buildGoModule rec {
@@ -22,13 +24,25 @@ buildGoModule rec {
     "-X github.com/sunny0826/kubecm/version.Version=${version}"
   ];
 
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd kubecm \
+      --bash <($out/bin/kubecm completion bash) \
+      --fish <($out/bin/kubecm completion fish) \
+      --zsh <($out/bin/kubecm completion zsh)
+  '';
+
   doCheck = false;
 
   meta = with lib; {
     description = "Manage your kubeconfig more easily";
     homepage = "https://github.com/sunny0826/kubecm/";
     license = licenses.asl20;
-    maintainers = with maintainers; [ qjoly ];
+    maintainers = with maintainers; [
+      qjoly
+      sailord
+    ];
     mainProgram = "kubecm";
   };
 }
