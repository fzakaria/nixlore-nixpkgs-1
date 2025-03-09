From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vcluster: 0.19.7 -> 0.23.0
Date: Sun, 09 Mar 2025 18:42:29 +0000
Message-ID: <388502.patch.fb33190840ba@nixpkgs.nixlore.dev>
In-Reply-To: <388502@nixpkgs.nixlore.dev>
References: <388502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388502/commits/fb33190840bac4b7fd6c187e5730392c279fb6c7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vc/vcluster/package.nix | 25 ++++++++-----------------
 1 file changed, 8 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/vc/vcluster/package.nix b/pkgs/by-name/vc/vcluster/package.nix
index 9af18805a12c..1dca1b26f76b 100644
--- a/pkgs/by-name/vc/vcluster/package.nix
+++ b/pkgs/by-name/vc/vcluster/package.nix
@@ -1,9 +1,8 @@
 {
+  lib,
   buildGoModule,
   fetchFromGitHub,
   go,
-  installShellFiles,
-  lib,
   nix-update-script,
   testers,
   vcluster,
@@ -11,13 +10,13 @@
 
 buildGoModule rec {
   pname = "vcluster";
-  version = "0.19.7";
+  version = "0.23.0";
 
   src = fetchFromGitHub {
     owner = "loft-sh";
     repo = "vcluster";
-    rev = "v${version}";
-    hash = "sha256-sO/kpbzoAy4ohmLZ3Q7+HzoC0NoK2y0qkJ6Ib8TlEns=";
+    tag = "v${version}";
+    hash = "sha256-zW3iqVuyuoHxOzCr5dMMO5ULqD/w5huCxmOunO5rmFw=";
   };
 
   vendorHash = null;
@@ -31,28 +30,20 @@ buildGoModule rec {
     "-X main.goVersion=${lib.getVersion go}"
   ];
 
-  nativeBuildInputs = [ installShellFiles ];
-
   # Test is disabled because e2e tests expect k8s.
   doCheck = false;
 
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/bin
-    install -Dm755 "$GOPATH/bin/vclusterctl" -T $out/bin/vcluster
-    runHook postInstall
-  '';
 
-  postInstall = ''
-    installShellCompletion --cmd vcluster \
-      --bash <($out/bin/vcluster completion bash) \
-      --fish <($out/bin/vcluster completion fish) \
-      --zsh <($out/bin/vcluster completion zsh)
+    install -Dm755 $GOPATH/bin/vclusterctl $out/bin/vcluster
+
+    runHook postInstall
   '';
 
   passthru.tests.version = testers.testVersion {
     package = vcluster;
-    command = "vcluster --version";
+    command = "HOME=$(mktemp -d) vcluster --version";
   };
 
   passthru.updateScript = nix-update-script { };
