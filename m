From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_golangci-lint:_2.1.6_=E2=86=92_2.2.1?=
Date: Wed, 02 Jul 2025 17:09:00 +0000
Message-ID: <421854.patch.137916dc1dff@nixpkgs.nixlore.dev>
In-Reply-To: <421854@nixpkgs.nixlore.dev>
References: <421854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421854/commits/137916dc1dffb88fdc7b842fee6b4fa228afe14e
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/golangci-lint/package.nix | 45 ++++++++++++++---------
 1 file changed, 28 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/go/golangci-lint/package.nix b/pkgs/by-name/go/golangci-lint/package.nix
index 19522d6d5b0a..3bea8d9586a2 100644
--- a/pkgs/by-name/go/golangci-lint/package.nix
+++ b/pkgs/by-name/go/golangci-lint/package.nix
@@ -1,22 +1,24 @@
 {
-  buildGo124Module,
+  buildGoModule,
+  buildPackages,
   fetchFromGitHub,
-  lib,
   installShellFiles,
+  lib,
+  stdenv,
 }:
 
-buildGo124Module rec {
+buildGoModule (finalAttrs: {
   pname = "golangci-lint";
-  version = "2.1.6";
+  version = "2.2.1";
 
   src = fetchFromGitHub {
     owner = "golangci";
     repo = "golangci-lint";
-    rev = "v${version}";
-    hash = "sha256-L0TsVOUSU+nfxXyWsFLe+eU4ZxWbW3bHByQVatsTpXA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-c71Oe1PrH2PfbvOb0/gw9q/BxqC8zoxN+31FWV8rcsU=";
   };
 
-  vendorHash = "sha256-tYoAUumnHgA8Al3jKjS8P/ZkUlfbmmmBcJYUR7+5u9w=";
+  vendorHash = "sha256-iYfgvY2hboawbdzMvuSYeHeKN5E00hevk/kRz5jNlkw=";
 
   subPackages = [ "cmd/golangci-lint" ];
 
@@ -24,22 +26,31 @@ buildGo124Module rec {
 
   ldflags = [
     "-s"
-    "-X main.version=${version}"
-    "-X main.commit=v${version}"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+    "-X main.commit=v${finalAttrs.version}"
     "-X main.date=19700101-00:00:00"
   ];
 
-  postInstall = ''
-    for shell in bash zsh fish; do
-      HOME=$TMPDIR $out/bin/golangci-lint completion $shell > golangci-lint.$shell
-      installShellCompletion golangci-lint.$shell
-    done
-  '';
+  postInstall =
+    let
+      golangcilintBin =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out"
+        else
+          lib.getBin buildPackages.golangci-lint;
+    in
+    ''
+      installShellCompletion --cmd golangci-lint \
+        --bash <(${golangcilintBin}/bin/golangci-lint completion bash) \
+        --fish <(${golangcilintBin}/bin/golangci-lint completion fish) \
+        --zsh <(${golangcilintBin}/bin/golangci-lint completion zsh)
+    '';
 
   meta = {
     description = "Fast linters Runner for Go";
     homepage = "https://golangci-lint.run/";
-    changelog = "https://github.com/golangci/golangci-lint/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/golangci/golangci-lint/blob/v${finalAttrs.version}/CHANGELOG.md";
     mainProgram = "golangci-lint";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
@@ -47,4 +58,4 @@ buildGo124Module rec {
       mic92
     ];
   };
-}
+})
