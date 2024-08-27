From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] tests/nvidia-container-toolkit: strip {no,one}-nvidia prefix as obvious from the context
Date: Tue, 27 Aug 2024 11:19:09 +0000
Message-ID: <337685.patch.fa5ed3e9b2e3@nixpkgs.nixlore.dev>
In-Reply-To: <337685@nixpkgs.nixlore.dev>
References: <337685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337685/commits/fa5ed3e9b2e3f677ca10417d2653f440f775d230
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0780a3ebc81069648e4ab57d3f5603d1d59d953c)
---
 nixos/tests/nvidia-container-toolkit.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/nixos/tests/nvidia-container-toolkit.nix b/nixos/tests/nvidia-container-toolkit.nix
index 59105c5be15a..3cad0f6fc227 100644
--- a/nixos/tests/nvidia-container-toolkit.nix
+++ b/nixos/tests/nvidia-container-toolkit.nix
@@ -99,7 +99,7 @@ import ./make-test-python.nix (
       maintainers = [ ereslibre ];
     };
     nodes = {
-      no-nvidia-gpus =
+      no-gpus =
         { config, ... }:
         {
           environment.systemPackages = with pkgs; [ jq ];
@@ -112,7 +112,7 @@ import ./make-test-python.nix (
           };
         };
 
-      nvidia-one-gpu =
+      one-gpu =
         { config, pkgs, ... }:
         {
           virtualisation.diskSize = 10240;
@@ -131,7 +131,7 @@ import ./make-test-python.nix (
           virtualisation.containers.enable = true;
         };
 
-      nvidia-one-gpu-invalid-host-paths =
+      one-gpu-invalid-host-paths =
         { config, pkgs, ... }:
         {
           virtualisation.diskSize = 10240;
@@ -158,19 +158,19 @@ import ./make-test-python.nix (
       start_all()
 
       with subtest("Generate an empty CDI spec for a machine with no Nvidia GPUs"):
-        no_nvidia_gpus.wait_for_unit("nvidia-container-toolkit-cdi-generator.service")
-        no_nvidia_gpus.succeed("cat /var/run/cdi/nvidia-container-toolkit.json | jq")
+        no_gpus.wait_for_unit("nvidia-container-toolkit-cdi-generator.service")
+        no_gpus.succeed("cat /var/run/cdi/nvidia-container-toolkit.json | jq")
 
       with subtest("Podman loads the generated CDI spec for a machine with an Nvidia GPU"):
-        nvidia_one_gpu.wait_for_unit("nvidia-container-toolkit-cdi-generator.service")
-        nvidia_one_gpu.succeed("cat /var/run/cdi/nvidia-container-toolkit.json | jq")
-        nvidia_one_gpu.succeed("podman load < ${testContainerImage}")
-        print(nvidia_one_gpu.succeed("podman run --pull=never --device=nvidia.com/gpu=all -v /run/opengl-driver:/run/opengl-driver:ro cdi-test:latest"))
+        one_gpu.wait_for_unit("nvidia-container-toolkit-cdi-generator.service")
+        one_gpu.succeed("cat /var/run/cdi/nvidia-container-toolkit.json | jq")
+        one_gpu.succeed("podman load < ${testContainerImage}")
+        print(one_gpu.succeed("podman run --pull=never --device=nvidia.com/gpu=all -v /run/opengl-driver:/run/opengl-driver:ro cdi-test:latest"))
 
       # Issue: https://github.com/NixOS/nixpkgs/issues/319201
       with subtest("The generated CDI spec skips specified non-existant paths in the host"):
-        nvidia_one_gpu_invalid_host_paths.wait_for_unit("nvidia-container-toolkit-cdi-generator.service")
-        nvidia_one_gpu_invalid_host_paths.fail("grep 'non-existant-path' /var/run/cdi/nvidia-container-toolkit.json")
+        one_gpu_invalid_host_paths.wait_for_unit("nvidia-container-toolkit-cdi-generator.service")
+        one_gpu_invalid_host_paths.fail("grep 'non-existant-path' /var/run/cdi/nvidia-container-toolkit.json")
     '';
   }
 )
