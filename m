From: "Mattias Cockburn Chaparro" <mattias.cockburn_chaparro@stackit.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zarf: 0.54.0 -> 0.55.6
Date: Tue, 03 Jun 2025 12:35:45 +0000
Message-ID: <413577.patch.06ca99e301eb@nixpkgs.nixlore.dev>
In-Reply-To: <413577@nixpkgs.nixlore.dev>
References: <413577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413577/commits/06ca99e301ebdd332f72576d731edc193d8b6913
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/za/zarf/package.nix | 25 ++++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/za/zarf/package.nix b/pkgs/by-name/za/zarf/package.nix
index ad9d25b60d3a..e000d9ae9eef 100644
--- a/pkgs/by-name/za/zarf/package.nix
+++ b/pkgs/by-name/za/zarf/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule rec {
   pname = "zarf";
-  version = "0.54.0";
+  version = "0.55.6";
 
   src = fetchFromGitHub {
     owner = "zarf-dev";
     repo = "zarf";
-    rev = "v${version}";
-    hash = "sha256-rY9xWqJ+2Yfs6VRHTF89LmuEruAavDI7MgBm4UFEuBs=";
+    tag = "v${version}";
+    hash = "sha256-UoTbw5QW9HpGDWHOC0Wv/4FaTKWEztHRp/XAOatqqjs=";
   };
 
-  vendorHash = "sha256-Cz+w0tOEamCxf61hvQ03X/kXPY+qrmdBN8s26lr/wZ8=";
+  vendorHash = "sha256-AJd/QVL+ZoLORqeYrC/WkRtggYd3nhg8AEZ9Gb1j2tQ=";
   proxyVendor = true;
 
   nativeBuildInputs = [ installShellFiles ];
@@ -25,6 +25,7 @@ buildGoModule rec {
   preBuild = ''
     mkdir -p build/ui
     touch build/ui/index.html
+    rm -rf hack/schema
   '';
 
   doCheck = false;
@@ -33,11 +34,11 @@ buildGoModule rec {
     "-s"
     "-w"
     "-X"
-    "github.com/zarf-dev/zarf/src/config.CLIVersion=${src.rev}"
+    "github.com/zarf-dev/zarf/src/config.CLIVersion=${src.tag}"
     "-X"
-    "k8s.io/component-base/version.gitVersion=v0.0.0+zarf${src.rev}"
+    "k8s.io/component-base/version.gitVersion=v0.0.0+zarf${src.tag}"
     "-X"
-    "k8s.io/component-base/version.gitCommit=${src.rev}"
+    "k8s.io/component-base/version.gitCommit=${src.tag}"
     "-X"
     "k8s.io/component-base/version.buildDate=1970-01-01T00:00:00Z"
   ];
@@ -45,9 +46,9 @@ buildGoModule rec {
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     export K9S_LOGS_DIR=$(mktemp -d)
     installShellCompletion --cmd zarf \
-      --bash <($out/bin/zarf completion --no-log-file bash) \
-      --fish <($out/bin/zarf completion --no-log-file fish) \
-      --zsh  <($out/bin/zarf completion --no-log-file zsh)
+      --bash <($out/bin/zarf completion bash) \
+      --fish <($out/bin/zarf completion fish) \
+      --zsh  <($out/bin/zarf completion zsh)
   '';
 
   meta = with lib; {
@@ -55,6 +56,8 @@ buildGoModule rec {
     mainProgram = "zarf";
     homepage = "https://zarf.dev";
     license = licenses.asl20;
-    maintainers = with maintainers; [ ragingpastry ];
+    maintainers = with maintainers; [
+      ragingpastry
+    ];
   };
 }
