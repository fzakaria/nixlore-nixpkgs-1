From: "joshvanl" <me@joshvanl.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cmctl: 1.14.7 -> 2.2.0
Date: Thu, 01 May 2025 18:24:56 +0000
Message-ID: <403384.patch.3ec1e2ac96e4@nixpkgs.nixlore.dev>
In-Reply-To: <403384@nixpkgs.nixlore.dev>
References: <403384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403384/commits/3ec1e2ac96e41e4f949a4cb7cace52f545e88950
X-GitHub-Login: JoshVanL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: joshvanl <me@joshvanl.dev>
---
 pkgs/by-name/cm/cmctl/package.nix | 43 ++++++++++---------------------
 1 file changed, 14 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/cm/cmctl/package.nix b/pkgs/by-name/cm/cmctl/package.nix
index 7f72b847e4d8..1cc5c7706d52 100644
--- a/pkgs/by-name/cm/cmctl/package.nix
+++ b/pkgs/by-name/cm/cmctl/package.nix
@@ -9,24 +9,20 @@
 
 buildGoModule rec {
   pname = "cmctl";
-  version = "1.14.7";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "cert-manager";
-    repo = "cert-manager";
+    repo = "cmctl";
     rev = "v${version}";
-    hash = "sha256-ZvrR8k1jiyAMUKM9VA6vKH2uhMKnd22OQe08CIlxXjs=";
+    hash = "sha256-Kr7vwVW6v08QRbJDs2u0vK241ljNfhLVYIQCBl31QSs=";
   };
 
-  sourceRoot = "${src.name}/cmd/ctl";
-
-  vendorHash = "sha256-qaSzAPNVe25Fbbfqy0OFFnMJ21IlWuoJKwnT7y2wmOs=";
+  vendorHash = "sha256-D83Ufpa7PLQWBCHX5d51me3aYprGzc9RoKVma2Ax1Is=";
 
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/cert-manager/cert-manager/cmd/ctl/pkg/build.name=cmctl"
-    "-X github.com/cert-manager/cert-manager/cmd/ctl/pkg/build/commands.registerCompletion=true"
     "-X github.com/cert-manager/cert-manager/pkg/util.AppVersion=v${version}"
     "-X github.com/cert-manager/cert-manager/pkg/util.AppGitCommit=${src.rev}"
   ];
@@ -35,36 +31,25 @@ buildGoModule rec {
     installShellFiles
   ];
 
-  # Trusted by this computer: no: x509: “cert-manager” certificate is not trusted
-  doCheck = !stdenv.hostPlatform.isDarwin;
+  checkPhase = ''
+    go test --race $(go list ./... | grep -v /test/)
+  '';
 
-  postInstall =
-    ''
-      mv $out/bin/ctl $out/bin/cmctl
-    ''
-    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-      installShellCompletion --cmd cmctl \
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd cmctl \
         --bash <($out/bin/cmctl completion bash) \
         --fish <($out/bin/cmctl completion fish) \
         --zsh <($out/bin/cmctl completion zsh)
-    '';
-
-  passthru.updateScript = nix-update-script { };
+  '';
 
   meta = with lib; {
-    description = "CLI tool for managing cert-manager service on Kubernetes clusters";
+    description = "`cmctl` is the command line utility that makes cert-manager'ing easier.";
     mainProgram = "cmctl";
     longDescription = ''
-      cert-manager adds certificates and certificate issuers as resource types
-      in Kubernetes clusters, and simplifies the process of obtaining, renewing
-      and using those certificates.
-
-      It can issue certificates from a variety of supported sources, including
-      Let's Encrypt, HashiCorp Vault, and Venafi as well as private PKI, and it
-      ensures certificates remain valid and up to date, attempting to renew
-      certificates at an appropriate time before expiry.
+      cmctl is a command line tool that can help you manage cert-manager and
+      its resources inside your cluster.
     '';
-    downloadPage = "https://github.com/cert-manager/cert-manager";
+    downloadPage = "https://github.com/cert-manager/cmctl";
     license = licenses.asl20;
     homepage = "https://cert-manager.io/";
     maintainers = with maintainers; [ joshvanl ];
