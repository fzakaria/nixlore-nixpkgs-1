From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kluctl: 2.26.0 -> 2.27.0
Date: Thu, 03 Jul 2025 20:15:58 +0000
Message-ID: <422196.patch.79320c69068f@nixpkgs.nixlore.dev>
In-Reply-To: <422196@nixpkgs.nixlore.dev>
References: <422196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422196/commits/79320c69068fc21d89e73d60ba14165f498cd1d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kl/kluctl/package.nix | 45 +++++++++++++++++++-----------
 1 file changed, 28 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/kl/kluctl/package.nix b/pkgs/by-name/kl/kluctl/package.nix
index 743672a9a276..4f901e00ba24 100644
--- a/pkgs/by-name/kl/kluctl/package.nix
+++ b/pkgs/by-name/kl/kluctl/package.nix
@@ -1,61 +1,72 @@
 {
   lib,
+  stdenv,
   buildGoModule,
+  buildPackages,
   fetchFromGitHub,
+  installShellFiles,
   testers,
   makeWrapper,
   python310,
-  kluctl,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "kluctl";
-  version = "2.26.0";
+  version = "2.27.0";
 
   src = fetchFromGitHub {
     owner = "kluctl";
     repo = "kluctl";
-    rev = "v${version}";
-    hash = "sha256-qtntImc+fiRPMUHVM4A8d2e17zklV47CJ10M9A8oa7k=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-m/bfZb+sp0gqxfMdBr/gAOxfYHdrPwKRcJAqprkAkQE=";
   };
 
   subPackages = [ "cmd" ];
 
-  vendorHash = "sha256-89VEYX8xBdV36hHNIaRP8JoXTEGXmgzL7iL/Y4+1mzA=";
+  vendorHash = "sha256-TKMMMZ+8bv5kKgrHIp3CXmt4tpi5VejPpXv/oiX4M3c=";
 
   ldflags = [
     "-s"
     "-w"
-    "-X main.version=v${version}"
+    "-X main.version=v${finalAttrs.version}"
   ];
 
   # Depends on docker
   doCheck = false;
 
   nativeBuildInputs = [
+    installShellFiles
     makeWrapper
   ];
 
   passthru.tests.version = testers.testVersion {
-    package = kluctl;
-    version = "v${version}";
+    package = finalAttrs.finalPackage;
+    version = "v${finalAttrs.version}";
   };
 
-  postInstall = ''
-    mv $out/bin/{cmd,kluctl}
-    wrapProgram $out/bin/kluctl \
+  postInstall =
+    let
+      emulator = stdenv.hostPlatform.emulator buildPackages;
+    in
+    ''
+      mv $out/bin/{cmd,kluctl}
+      wrapProgram $out/bin/kluctl \
         --set KLUCTL_USE_SYSTEM_PYTHON 1 \
         --prefix PATH : '${lib.makeBinPath [ python310 ]}'
-  '';
+      installShellCompletion --cmd kluctl \
+        --bash <(${emulator} $out/bin/kluctl completion bash) \
+        --fish <(${emulator} $out/bin/kluctl completion fish) \
+        --zsh  <(${emulator} $out/bin/kluctl completion zsh)
+    '';
 
-  meta = with lib; {
+  meta = {
     description = "Missing glue to put together large Kubernetes deployments";
     mainProgram = "kluctl";
     homepage = "https://kluctl.io/";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
       sikmir
       netthier
     ];
   };
-}
+})
