From: "Marcelo Giles" <marcelogiles@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] add shell completion
Date: Thu, 21 Nov 2024 00:05:47 +0000
Message-ID: <357718.patch.d9056ab9d68d@nixpkgs.nixlore.dev>
In-Reply-To: <357718@nixpkgs.nixlore.dev>
References: <357718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357718/commits/d9056ab9d68d05b4a51b93757720b915f403f1de
X-GitHub-Login: mrgiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudquery/package.nix | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cl/cloudquery/package.nix b/pkgs/by-name/cl/cloudquery/package.nix
index 3b245cf82414..d1ff8af97edf 100644
--- a/pkgs/by-name/cl/cloudquery/package.nix
+++ b/pkgs/by-name/cl/cloudquery/package.nix
@@ -2,6 +2,8 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  installShellFiles,
+  stdenvNoCC,
 }:
 
 buildGoModule rec {
@@ -21,6 +23,10 @@ buildGoModule rec {
 
   modRoot = "cli";
 
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
   # Some checks fail to download deps
   doCheck = false;
 
@@ -30,10 +36,17 @@ buildGoModule rec {
     "-X github.com/cloudquery/cloudquery/cli/cmd.Version=${version}"
   ];
 
-  postInstall = ''
-    mv $out/bin/cli $out/bin/cloudquery
-    rm $out/bin/gen
-  '';
+  postInstall =
+    ''
+      mv $out/bin/cli $out/bin/cloudquery
+      rm $out/bin/gen
+    ''
+    + lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
+      installShellCompletion --cmd cloudquery \
+        --bash <($out/bin/cloudquery completion bash) \
+        --fish <($out/bin/cloudquery completion fish) \
+        --zsh <($out/bin/cloudquery completion zsh)
+    '';
 
   meta = {
     description = "Data movement tool to sync data from any source to any destination";
