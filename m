From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] tests/nvidia-container-toolkit: mv shared config to `defaults`
Date: Tue, 27 Aug 2024 11:19:11 +0000
Message-ID: <337685.patch.d83d79cf74ff@nixpkgs.nixlore.dev>
In-Reply-To: <337685@nixpkgs.nixlore.dev>
References: <337685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337685/commits/d83d79cf74ffc14017f9b66a72fe53719323be03
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f72b7b56fb6f8d6c1839c0dc70477ad4c8193e10)
---
 nixos/tests/all-tests.nix                |   2 +-
 nixos/tests/nvidia-container-toolkit.nix | 289 ++++++++++-------------
 2 files changed, 132 insertions(+), 159 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 34108abdefc7..06e8fdc8c717 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -671,7 +671,7 @@ in {
   ntfy-sh = handleTest ./ntfy-sh.nix {};
   ntfy-sh-migration = handleTest ./ntfy-sh-migration.nix {};
   ntpd-rs = handleTest ./ntpd-rs.nix {};
-  nvidia-container-toolkit = handleTest ./nvidia-container-toolkit.nix {};
+  nvidia-container-toolkit = runTest ./nvidia-container-toolkit.nix;
   nvmetcfg = handleTest ./nvmetcfg.nix {};
   nzbget = handleTest ./nzbget.nix {};
   nzbhydra2 = handleTest ./nzbhydra2.nix {};
diff --git a/nixos/tests/nvidia-container-toolkit.nix b/nixos/tests/nvidia-container-toolkit.nix
index 8c4fa9b6e933..b22b989c0814 100644
--- a/nixos/tests/nvidia-container-toolkit.nix
+++ b/nixos/tests/nvidia-container-toolkit.nix
@@ -1,176 +1,149 @@
-import ./make-test-python.nix (
-  {
-    pkgs,
-    lib,
-    system,
-    ...
-  }:
-  let
-    testCDIScript = pkgs.writeShellScriptBin "test-cdi" ''
-      die() {
-        echo "$1"
-        exit 1
-      }
+{ pkgs, lib, ... }:
+let
+  testCDIScript = pkgs.writeShellScriptBin "test-cdi" ''
+    die() {
+      echo "$1"
+      exit 1
+    }
 
-      check_file_referential_integrity() {
-        echo "checking $1 referential integrity"
-        ( ${pkgs.glibc.bin}/bin/ldd "$1" | ${lib.getExe pkgs.gnugrep} "not found" &> /dev/null ) && return 1
-        return 0
-      }
+    check_file_referential_integrity() {
+      echo "checking $1 referential integrity"
+      ( ${pkgs.glibc.bin}/bin/ldd "$1" | ${lib.getExe pkgs.gnugrep} "not found" &> /dev/null ) && return 1
+      return 0
+    }
 
-      check_directory_referential_integrity() {
-        ${lib.getExe pkgs.findutils} "$1" -type f -print0 | while read -d $'\0' file; do
-          if [[ $(${lib.getExe pkgs.file} "$file" | ${lib.getExe pkgs.gnugrep} ELF) ]]; then
-            check_file_referential_integrity "$file" || exit 1
-          else
-            echo "skipping $file: not an ELF file"
-          fi
-        done
-      }
+    check_directory_referential_integrity() {
+      ${lib.getExe pkgs.findutils} "$1" -type f -print0 | while read -d $'\0' file; do
+        if [[ $(${lib.getExe pkgs.file} "$file" | ${lib.getExe pkgs.gnugrep} ELF) ]]; then
+          check_file_referential_integrity "$file" || exit 1
+        else
+          echo "skipping $file: not an ELF file"
+        fi
+      done
+    }
 
-      check_directory_referential_integrity "/usr/bin" || exit 1
-      check_directory_referential_integrity "${pkgs.addDriverRunpath.driverLink}" || exit 1
-      check_directory_referential_integrity "/usr/local/nvidia" || exit 1
-    '';
-    testContainerImage = pkgs.dockerTools.buildImage {
-      name = "cdi-test";
-      tag = "latest";
-      config = {
-        Cmd = [ (lib.getExe testCDIScript) ];
-      };
-      copyToRoot = with pkgs.dockerTools; [
-        usrBinEnv
-        binSh
-      ];
+    check_directory_referential_integrity "/usr/bin" || exit 1
+    check_directory_referential_integrity "${pkgs.addDriverRunpath.driverLink}" || exit 1
+    check_directory_referential_integrity "/usr/local/nvidia" || exit 1
+  '';
+  testContainerImage = pkgs.dockerTools.buildImage {
+    name = "cdi-test";
+    tag = "latest";
+    config = {
+      Cmd = [ (lib.getExe testCDIScript) ];
     };
-    emptyCDISpec = ''
-      {
-        "cdiVersion": "0.5.0",
-        "kind": "nvidia.com/gpu",
-        "devices": [
-          {
-            "name": "all",
-            "containerEdits": {
-              "deviceNodes": [
-                {
-                  "path": "/dev/urandom"
-                }
-              ],
-              "hooks": [],
-              "mounts": []
-            }
+    copyToRoot = with pkgs.dockerTools; [
+      usrBinEnv
+      binSh
+    ];
+  };
+  emptyCDISpec = ''
+    {
+      "cdiVersion": "0.5.0",
+      "kind": "nvidia.com/gpu",
+      "devices": [
+        {
+          "name": "all",
+          "containerEdits": {
+            "deviceNodes": [
+              {
+                "path": "/dev/urandom"
+              }
+            ],
+            "hooks": [],
+            "mounts": []
           }
-        ],
-        "containerEdits": {
-          "deviceNodes": [],
-          "hooks": [],
-          "mounts": []
         }
+      ],
+      "containerEdits": {
+        "deviceNodes": [],
+        "hooks": [],
+        "mounts": []
       }
-    '';
-    nvidia-container-toolkit = {
-      enable = true;
-      package = pkgs.stdenv.mkDerivation {
-        pname = "nvidia-ctk-dummy";
-        version = "1.0.0";
-        dontUnpack = true;
-        dontBuild = true;
+    }
+  '';
+  nvidia-container-toolkit = {
+    enable = true;
+    package = pkgs.stdenv.mkDerivation {
+      pname = "nvidia-ctk-dummy";
+      version = "1.0.0";
+      dontUnpack = true;
+      dontBuild = true;
 
-        inherit emptyCDISpec;
-        passAsFile = [ "emptyCDISpec" ];
+      inherit emptyCDISpec;
+      passAsFile = [ "emptyCDISpec" ];
 
-        installPhase = ''
-          mkdir -p $out/bin $out/share/nvidia-container-toolkit
-          cp "$emptyCDISpecPath" "$out/share/nvidia-container-toolkit/spec.json"
-          echo -n "$emptyCDISpec" > "$out/bin/nvidia-ctk";
-          cat << EOF > "$out/bin/nvidia-ctk"
-          #!${pkgs.runtimeShell}
-          cat "$out/share/nvidia-container-toolkit/spec.json"
-          EOF
-          chmod +x $out/bin/nvidia-ctk
-        '';
-        meta.mainProgram = "nvidia-ctk";
+      installPhase = ''
+        mkdir -p $out/bin $out/share/nvidia-container-toolkit
+        cp "$emptyCDISpecPath" "$out/share/nvidia-container-toolkit/spec.json"
+        echo -n "$emptyCDISpec" > "$out/bin/nvidia-ctk";
+        cat << EOF > "$out/bin/nvidia-ctk"
+        #!${pkgs.runtimeShell}
+        cat "$out/share/nvidia-container-toolkit/spec.json"
+        EOF
+        chmod +x $out/bin/nvidia-ctk
+      '';
+      meta.mainProgram = "nvidia-ctk";
+    };
+  };
+in
+{
+  name = "nvidia-container-toolkit";
+  meta = with lib.maintainers; {
+    maintainers = [ ereslibre ];
+  };
+  defaults =
+    { config, ... }:
+    {
+      environment.systemPackages = with pkgs; [ jq ];
+      virtualisation.diskSize = lib.mkDefault 10240;
+      virtualisation.containers.enable = lib.mkDefault true;
+      hardware = {
+        inherit nvidia-container-toolkit;
+        nvidia = {
+          open = true;
+          package = config.boot.kernelPackages.nvidiaPackages.stable.open;
+        };
+        graphics.enable = lib.mkDefault true;
       };
     };
-  in
-  {
-    name = "nvidia-container-toolkit";
-    meta = with lib.maintainers; {
-      maintainers = [ ereslibre ];
+  nodes = {
+    no-gpus = {
+      virtualisation.containers.enable = false;
+      hardware.graphics.enable = false;
     };
-    nodes = {
-      no-gpus =
-        { config, ... }:
-        {
-          environment.systemPackages = with pkgs; [ jq ];
-          hardware = {
-            inherit nvidia-container-toolkit;
-            nvidia = {
-              open = true;
-              package = config.boot.kernelPackages.nvidiaPackages.stable.open;
-            };
-          };
-        };
-
-      one-gpu =
-        { config, pkgs, ... }:
-        {
-          virtualisation.diskSize = 10240;
-          environment.systemPackages = with pkgs; [
-            jq
-            podman
-          ];
-          hardware = {
-            inherit nvidia-container-toolkit;
-            nvidia = {
-              open = true;
-              package = config.boot.kernelPackages.nvidiaPackages.stable.open;
-            };
-            graphics.enable = true;
-          };
-          virtualisation.containers.enable = true;
-        };
+    one-gpu =
+      { pkgs, ... }:
+      {
+        environment.systemPackages = with pkgs; [ podman ];
+        hardware.graphics.enable = true;
+      };
 
-      one-gpu-invalid-host-paths =
-        { config, pkgs, ... }:
+    one-gpu-invalid-host-paths = {
+      hardware.nvidia-container-toolkit.mounts = [
         {
-          virtualisation.diskSize = 10240;
-          environment.systemPackages = with pkgs; [ jq ];
-          hardware = {
-            nvidia-container-toolkit = nvidia-container-toolkit // {
-              mounts = [
-                {
-                  hostPath = "/non-existant-path";
-                  containerPath = "/some/path";
-                }
-              ];
-            };
-            nvidia = {
-              open = true;
-              package = config.boot.kernelPackages.nvidiaPackages.stable.open;
-            };
-            graphics.enable = true;
-          };
-          virtualisation.containers.enable = true;
-        };
+          hostPath = "/non-existant-path";
+          containerPath = "/some/path";
+        }
+      ];
     };
-    testScript = ''
-      start_all()
+  };
+  testScript = ''
+    start_all()
 
-      with subtest("Generate an empty CDI spec for a machine with no Nvidia GPUs"):
-        no_gpus.wait_for_unit("nvidia-container-toolkit-cdi-generator.service")
-        no_gpus.succeed("cat /var/run/cdi/nvidia-container-toolkit.json | jq")
+    with subtest("Generate an empty CDI spec for a machine with no Nvidia GPUs"):
+      no_gpus.wait_for_unit("nvidia-container-toolkit-cdi-generator.service")
+      no_gpus.succeed("cat /var/run/cdi/nvidia-container-toolkit.json | jq")
 
-      with subtest("Podman loads the generated CDI spec for a machine with an Nvidia GPU"):
-        one_gpu.wait_for_unit("nvidia-container-toolkit-cdi-generator.service")
-        one_gpu.succeed("cat /var/run/cdi/nvidia-container-toolkit.json | jq")
-        one_gpu.succeed("podman load < ${testContainerImage}")
-        print(one_gpu.succeed("podman run --pull=never --device=nvidia.com/gpu=all -v /run/opengl-driver:/run/opengl-driver:ro cdi-test:latest"))
+    with subtest("Podman loads the generated CDI spec for a machine with an Nvidia GPU"):
+      one_gpu.wait_for_unit("nvidia-container-toolkit-cdi-generator.service")
+      one_gpu.succeed("cat /var/run/cdi/nvidia-container-toolkit.json | jq")
+      one_gpu.succeed("podman load < ${testContainerImage}")
+      print(one_gpu.succeed("podman run --pull=never --device=nvidia.com/gpu=all -v /run/opengl-driver:/run/opengl-driver:ro cdi-test:latest"))
 
-      # Issue: https://github.com/NixOS/nixpkgs/issues/319201
-      with subtest("The generated CDI spec skips specified non-existant paths in the host"):
-        one_gpu_invalid_host_paths.wait_for_unit("nvidia-container-toolkit-cdi-generator.service")
-        one_gpu_invalid_host_paths.fail("grep 'non-existant-path' /var/run/cdi/nvidia-container-toolkit.json")
-    '';
-  }
-)
+    # Issue: https://github.com/NixOS/nixpkgs/issues/319201
+    with subtest("The generated CDI spec skips specified non-existant paths in the host"):
+      one_gpu_invalid_host_paths.wait_for_unit("nvidia-container-toolkit-cdi-generator.service")
+      one_gpu_invalid_host_paths.fail("grep 'non-existant-path' /var/run/cdi/nvidia-container-toolkit.json")
+  '';
+}
