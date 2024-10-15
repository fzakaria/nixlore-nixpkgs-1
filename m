From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cilium-cli: 0.16.15 -> 0.16.19
Date: Tue, 15 Oct 2024 22:16:03 +0000
Message-ID: <348904.patch.76c85f6703b7@nixpkgs.nixlore.dev>
In-Reply-To: <348904@nixpkgs.nixlore.dev>
References: <348904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348904/commits/76c85f6703b728231d2df4e480dece67d61da436
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cilium/cilium-cli/compare/refs/tags/v0.16.15...v0.16.19

Changelog: https://github.com/cilium/cilium-cli/releases/tag/v0.16.19
---
 .../networking/cluster/cilium/default.nix     | 37 ++++++++++++-------
 1 file changed, 23 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/networking/cluster/cilium/default.nix b/pkgs/applications/networking/cluster/cilium/default.nix
index fb097191cb58..b8c6111d1465 100644
--- a/pkgs/applications/networking/cluster/cilium/default.nix
+++ b/pkgs/applications/networking/cluster/cilium/default.nix
@@ -1,35 +1,38 @@
-{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
+{
+  lib,
+  buildGoModule,
+  cilium-cli,
+  fetchFromGitHub,
+  installShellFiles,
+  testers,
+}:
 
 buildGoModule rec {
   pname = "cilium-cli";
-  version = "0.16.15";
+  version = "0.16.19";
 
   src = fetchFromGitHub {
     owner = "cilium";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-5LqRHa0ytprwAAIl7iNZQ9zKnn5wNtFubQdvLuX9qGM=";
+    repo = "cilium-cli";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-I5HC1H517oCizZf2mcHOKmgJqnvPjkNVfDy2/9Kkw44=";
   };
 
+  nativeBuildInputs = [ installShellFiles ];
+
   vendorHash = null;
 
   subPackages = [ "cmd/cilium" ];
 
   ldflags = [
     "-s" "-w"
-    "-X github.com/cilium/cilium-cli/defaults.CLIVersion=${version}"
+    "-X=github.com/cilium/cilium-cli/defaults.CLIVersion=${version}"
   ];
 
   # Required to workaround install check error:
   # 2022/06/25 10:36:22 Unable to start gops: mkdir /homeless-shelter: permission denied
   HOME = "$TMPDIR";
 
-  doInstallCheck = true;
-  installCheckPhase = ''
-    $out/bin/cilium version --client | grep ${version} > /dev/null
-  '';
-
-  nativeBuildInputs = [ installShellFiles ];
   postInstall = ''
     installShellCompletion --cmd cilium \
       --bash <($out/bin/cilium completion bash) \
@@ -37,11 +40,17 @@ buildGoModule rec {
       --zsh <($out/bin/cilium completion zsh)
   '';
 
+  passthru.tests.version = testers.testVersion {
+    package = cilium-cli;
+    command = "cilium version --client";
+    version = "${version}";
+  };
+
   meta = {
-    changelog = "https://github.com/cilium/cilium-cli/releases/tag/v${version}";
     description = "CLI to install, manage & troubleshoot Kubernetes clusters running Cilium";
-    license = lib.licenses.asl20;
     homepage = "https://www.cilium.io/";
+    changelog = "https://github.com/cilium/cilium-cli/releases/tag/v${version}";
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ bryanasdev000 humancalico qjoly ];
     mainProgram = "cilium";
   };
