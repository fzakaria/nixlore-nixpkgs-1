From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] tests/nvidia-container-toolkit: less nesting
Date: Tue, 27 Aug 2024 11:19:08 +0000
Message-ID: <337685.patch.5046828943ad@nixpkgs.nixlore.dev>
In-Reply-To: <337685@nixpkgs.nixlore.dev>
References: <337685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337685/commits/5046828943adb4a881288896d8878c68c8e2045e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1e571aeab4c10daa086f1a8a78bb562b8e8ed245)
---
 nixos/tests/nvidia-container-toolkit.nix | 131 +++++++++++------------
 1 file changed, 65 insertions(+), 66 deletions(-)

diff --git a/nixos/tests/nvidia-container-toolkit.nix b/nixos/tests/nvidia-container-toolkit.nix
index aa174a8bd7cd..59105c5be15a 100644
--- a/nixos/tests/nvidia-container-toolkit.nix
+++ b/nixos/tests/nvidia-container-toolkit.nix
@@ -6,91 +6,90 @@ import ./make-test-python.nix (
     ...
   }:
   let
-    testContainerImage =
-      let
-        testCDIScript = pkgs.writeShellScriptBin "test-cdi" ''
-          die() {
-            echo "$1"
-            exit 1
-          }
+    testCDIScript = pkgs.writeShellScriptBin "test-cdi" ''
+      die() {
+        echo "$1"
+        exit 1
+      }
 
-          check_file_referential_integrity() {
-            echo "checking $1 referential integrity"
-            ( ${pkgs.glibc.bin}/bin/ldd "$1" | ${lib.getExe pkgs.gnugrep} "not found" &> /dev/null ) && return 1
-            return 0
-          }
+      check_file_referential_integrity() {
+        echo "checking $1 referential integrity"
+        ( ${pkgs.glibc.bin}/bin/ldd "$1" | ${lib.getExe pkgs.gnugrep} "not found" &> /dev/null ) && return 1
+        return 0
+      }
 
-          check_directory_referential_integrity() {
-            ${lib.getExe pkgs.findutils} "$1" -type f -print0 | while read -d $'\0' file; do
-              if [[ $(${lib.getExe pkgs.file} "$file" | ${lib.getExe pkgs.gnugrep} ELF) ]]; then
-                check_file_referential_integrity "$file" || exit 1
-              else
-                echo "skipping $file: not an ELF file"
-              fi
-            done
-          }
+      check_directory_referential_integrity() {
+        ${lib.getExe pkgs.findutils} "$1" -type f -print0 | while read -d $'\0' file; do
+          if [[ $(${lib.getExe pkgs.file} "$file" | ${lib.getExe pkgs.gnugrep} ELF) ]]; then
+            check_file_referential_integrity "$file" || exit 1
+          else
+            echo "skipping $file: not an ELF file"
+          fi
+        done
+      }
 
-          check_directory_referential_integrity "/usr/bin" || exit 1
-          check_directory_referential_integrity "${pkgs.addDriverRunpath.driverLink}" || exit 1
-          check_directory_referential_integrity "/usr/local/nvidia" || exit 1
-        '';
-      in
-      pkgs.dockerTools.buildImage {
-        name = "cdi-test";
-        tag = "latest";
-        config = {
-          Cmd = [ (lib.getExe testCDIScript) ];
-        };
-        copyToRoot = (
-          with pkgs.dockerTools;
-          [
-            usrBinEnv
-            binSh
-          ]
-        );
+      check_directory_referential_integrity "/usr/bin" || exit 1
+      check_directory_referential_integrity "${pkgs.addDriverRunpath.driverLink}" || exit 1
+      check_directory_referential_integrity "/usr/local/nvidia" || exit 1
+    '';
+    testContainerImage = pkgs.dockerTools.buildImage {
+      name = "cdi-test";
+      tag = "latest";
+      config = {
+        Cmd = [ (lib.getExe testCDIScript) ];
       };
+      copyToRoot = with pkgs.dockerTools; [
+        usrBinEnv
+        binSh
+      ];
+    };
     emptyCDISpec = ''
-      #! ${pkgs.runtimeShell}
-      cat <<CDI_DOCUMENT
-        {
-          "cdiVersion": "0.5.0",
-          "kind": "nvidia.com/gpu",
-          "devices": [
-            {
-              "name": "all",
-              "containerEdits": {
-                "deviceNodes": [
-                  {
-                    "path": "/dev/urandom"
-                  }
-                ],
-                "hooks": [],
-                "mounts": []
-              }
+      {
+        "cdiVersion": "0.5.0",
+        "kind": "nvidia.com/gpu",
+        "devices": [
+          {
+            "name": "all",
+            "containerEdits": {
+              "deviceNodes": [
+                {
+                  "path": "/dev/urandom"
+                }
+              ],
+              "hooks": [],
+              "mounts": []
             }
-          ],
-          "containerEdits": {
-            "deviceNodes": [],
-            "hooks": [],
-            "mounts": []
           }
+        ],
+        "containerEdits": {
+          "deviceNodes": [],
+          "hooks": [],
+          "mounts": []
         }
-      CDI_DOCUMENT
+      }
     '';
     nvidia-container-toolkit = {
       enable = true;
       package = pkgs.stdenv.mkDerivation {
-        name = "nvidia-ctk-dummy";
+        pname = "nvidia-ctk-dummy";
         version = "1.0.0";
         dontUnpack = true;
         dontBuild = true;
+
+        inherit emptyCDISpec;
+        passAsFile = [ "emptyCDISpec" ];
+
         installPhase = ''
-          mkdir -p $out/bin
-          cat <<EOF > $out/bin/nvidia-ctk
-            ${emptyCDISpec}
+          mkdir -p $out/bin $out/share/nvidia-container-toolkit
+          cp "$emptyCDISpecPath" "$out/share/nvidia-container-toolkit/spec.json"
+          echo -n "$emptyCDISpec" > "$out/bin/nvidia-ctk";
+          cat << EOF > "$out/bin/nvidia-ctk"
+          #!${pkgs.runtimeShell}
+          cat "$out/share/nvidia-container-toolkit/spec.json"
           EOF
           chmod +x $out/bin/nvidia-ctk
         '';
+        meta.mainProgram = "nvidia-ctk";
       };
     };
   in
