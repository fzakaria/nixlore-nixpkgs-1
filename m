From: =?utf-8?q?Rolf_Schr=C3=B6der?= <rolf.schroeder@limbus-medtec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tests/nextflow: Add tracing test case scenario.
Date: Sun, 27 Apr 2025 20:39:03 +0000
Message-ID: <402358.patch.d3434382941d@nixpkgs.nixlore.dev>
In-Reply-To: <402358@nixpkgs.nixlore.dev>
References: <402358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402358/commits/d3434382941d8153f334314691e03fb3d5f61521
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And: Use a custom docker image which also allows to run on all supported
platforms.
---
 nixos/tests/nextflow.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/nextflow.nix b/nixos/tests/nextflow.nix
index 62ce7d3ea571..4aeccaf1f0e3 100644
--- a/nixos/tests/nextflow.nix
+++ b/nixos/tests/nextflow.nix
@@ -1,9 +1,11 @@
 { pkgs, ... }:
 let
+  # This is the default image used by Nextflow if docker.enabled=true and no
+  # process.container is defined.
   bash = pkgs.dockerTools.pullImage {
     imageName = "quay.io/nextflow/bash";
     imageDigest = "sha256:bea0e244b7c5367b2b0de687e7d28f692013aa18970941c7dd184450125163ac";
-    sha256 = "161s9f24njjx87qrwq0c9nmnwvyc6iblcxka7hirw78lm7i9x4w5";
+    sha256 = "sha256-hZOe4qkUHZ4jPGp2Rlc0zG9uq00MYJ7xQV1KS4RLOpg="; # depends on $system!
     finalImageName = "quay.io/nextflow/bash";
   };
 
@@ -21,13 +23,16 @@ let
   };
   run-nextflow-pipeline = pkgs.writeShellApplication {
     name = "run-nextflow-pipeline";
-    runtimeInputs = [ pkgs.nextflow ];
     text = ''
       export NXF_OFFLINE=true
-      for b in false true; do
-        echo "docker.enabled = $b" > nextflow.config
-        cat nextflow.config
-        nextflow run -ansi-log false ${hello}
+      for d in true false; do
+        for t in true false; do
+          rm -f nextflow.config; touch nextflow.config
+          echo "docker.enabled = $d" >> nextflow.config
+          echo "trace.enabled = $t" >> nextflow.config
+          cat nextflow.config
+          nextflow run -ansi-log false ${hello}
+        done
       done
     '';
   };
@@ -40,8 +45,8 @@ in
     {
       environment.systemPackages = [
         run-nextflow-pipeline
-        pkgs.nextflow
       ];
+      programs.nextflow.enable = true;
       virtualisation = {
         docker.enable = true;
       };
