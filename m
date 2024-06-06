From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] grafana-alloy: install shell completions
Date: Thu, 06 Jun 2024 12:48:15 +0000
Message-ID: <317741.patch.255eb15db319@nixpkgs.nixlore.dev>
In-Reply-To: <317741@nixpkgs.nixlore.dev>
References: <317741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317741/commits/255eb15db3198790cc5ad5d98f39f7d37296c52f
X-GitHub-Login: vunso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grafana-alloy/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/grafana-alloy/package.nix b/pkgs/by-name/gr/grafana-alloy/package.nix
index 6bb05dd24291..63de413775e6 100644
--- a/pkgs/by-name/gr/grafana-alloy/package.nix
+++ b/pkgs/by-name/gr/grafana-alloy/package.nix
@@ -9,6 +9,7 @@
 , nodejs
 , grafana-alloy
 , nix-update-script
+, installShellFiles
 , testers
 }:
 
@@ -26,7 +27,7 @@ buildGoModule rec {
   proxyVendor = true;
   vendorHash = "sha256-6Xc2siImM1Dl716uGhtAGcn+PO2OLuYLxanzg8Ho6SA=";
 
-  nativeBuildInputs = [ fixup-yarn-lock yarn nodejs ];
+  nativeBuildInputs = [ fixup-yarn-lock yarn nodejs installShellFiles ];
 
   ldflags =
     let
@@ -93,6 +94,13 @@ buildGoModule rec {
       $out/bin/alloy
   '';
 
+  postInstall = ''
+    installShellCompletion --cmd alloy \
+      --bash <($out/bin/alloy completion bash) \
+      --fish <($out/bin/alloy completion fish) \
+      --zsh <($out/bin/alloy completion zsh)
+  '';
+
   passthru = {
     tests = {
       version = testers.testVersion {
