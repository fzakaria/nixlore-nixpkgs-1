From: "joshvanl" <me@joshvanl.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Review comments
Date: Thu, 01 May 2025 18:24:57 +0000
Message-ID: <403384.patch.ea9b3bb62d87@nixpkgs.nixlore.dev>
In-Reply-To: <403384@nixpkgs.nixlore.dev>
References: <403384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403384/commits/ea9b3bb62d871de6e8a9728b83cba039ce1f568b
X-GitHub-Login: JoshVanL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: joshvanl <me@joshvanl.dev>
---
 pkgs/by-name/cm/cmctl/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cm/cmctl/package.nix b/pkgs/by-name/cm/cmctl/package.nix
index 1cc5c7706d52..ed2fb521c0bd 100644
--- a/pkgs/by-name/cm/cmctl/package.nix
+++ b/pkgs/by-name/cm/cmctl/package.nix
@@ -35,6 +35,10 @@ buildGoModule rec {
     go test --race $(go list ./... | grep -v /test/)
   '';
 
+  # Trusted by this computer: no: x509: “cert-manager” certificate is not
+  # trusted
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd cmctl \
         --bash <($out/bin/cmctl completion bash) \
@@ -43,11 +47,11 @@ buildGoModule rec {
   '';
 
   meta = with lib; {
-    description = "`cmctl` is the command line utility that makes cert-manager'ing easier.";
+    description = "Command line utility to interact with a cert-manager instalation on Kubernetes";
     mainProgram = "cmctl";
     longDescription = ''
-      cmctl is a command line tool that can help you manage cert-manager and
-      its resources inside your cluster.
+      cmctl is a command line tool to help you manage cert-manager and its
+      resources inside your Kubernetes cluster.
     '';
     downloadPage = "https://github.com/cert-manager/cmctl";
     license = licenses.asl20;
