From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/ollama: add option to download models at build time
Date: Sun, 22 Jun 2025 11:26:40 +0000
Message-ID: <418967.patch.f19fe1e1218a@nixpkgs.nixlore.dev>
In-Reply-To: <418967@nixpkgs.nixlore.dev>
References: <418967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418967/commits/f19fe1e1218a5e486cd6b9458cc7a1d9a0e51621
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/ollama.nix | 72 ++++++++++++++++++++++++++
 nixos/tests/ollama.nix                 | 14 ++++-
 2 files changed, 84 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
index d6de23fe4c40..257db746d63a 100644
--- a/nixos/modules/services/misc/ollama.nix
+++ b/nixos/modules/services/misc/ollama.nix
@@ -161,6 +161,38 @@ in
           Search for models of your choice from: <https://ollama.com/library>
         '';
       };
+      preloadModels = lib.mkOption {
+        type = lib.types.listOf (
+          lib.types.submodule {
+            options = {
+              model = lib.mkOption {
+                type = types.str;
+                description = ''
+                  The name of the model to download.
+                  It may include the size, otherwise Ollama's default will be usedi.
+                '';
+              };
+              hash = lib.mkOption {
+                type = types.str;
+                description = ''
+                  The hash of the downloaded model.
+                  This hash is computed by Nix, not by Ollama.
+                '';
+              };
+            };
+          }
+        );
+        default = [ ];
+        example = [
+          {
+            model = "qwen3:0.6b";
+            hash = "sha256-jSZRsRY6nghyWUf2ishb7cYawD79+jcLu+f1CejjOk0=";
+          }
+        ];
+        description = ''
+          Download these models into the Nix store at build time.
+        '';
+      };
       openFirewall = lib.mkOption {
         type = types.bool;
         default = false;
@@ -309,6 +341,46 @@ in
       '';
     };
 
+    systemd.services.ollama-model-preloader = lib.mkIf (cfg.preloadModels != [ ]) {
+      wantedBy = [
+        "multi-user.target"
+        "ollama.service"
+      ];
+      before = [ "ollama.service" ];
+      serviceConfig = {
+        Type = "exec";
+      };
+      script =
+        let
+          fetchModel =
+            { model, hash }:
+            pkgs.runCommand model
+              {
+                outputHashAlgo = "sha256";
+                outputHashMode = "recursive";
+                outputHash = hash;
+              }
+              ''
+                mkdir -p $out
+                ${lib.getExe pkgs.omdd} get ${model} \
+                  | grep -o 'https://.*' \
+                  | sed 's|https://\(.*\)/v[0-9]\+/\(.*\)/manifests/\(.*\)$|&\n out=manifests/\1/\2/\3|; s|https://.*/blobs/\([^/]*\)$|&\n out=blobs/\1|' \
+                  | ${lib.getExe pkgs.aria2} -x16 -s16 -d$out -i-
+              '';
+        in
+        ''
+          for model in ${lib.concatMapStringsSep " " fetchModel cfg.preloadModels}; do
+            cd $model
+            find . -type f | while read f; do
+              if ! [ -e "${cfg.models}/$f" ]; then
+                mkdir -p "${cfg.models}/$(dirname $f)"
+                ln -s "$PWD/$f" "${cfg.models}/$f"
+              fi
+            done
+          done
+        '';
+    };
+
     networking.firewall = lib.mkIf cfg.openFirewall { allowedTCPPorts = [ cfg.port ]; };
 
     environment.systemPackages = [ ollamaPackage ];
diff --git a/nixos/tests/ollama.nix b/nixos/tests/ollama.nix
index 34347716af72..875a20d940a3 100644
--- a/nixos/tests/ollama.nix
+++ b/nixos/tests/ollama.nix
@@ -9,17 +9,26 @@ in
 
   nodes = {
     cpu =
-      { ... }:
       {
         services.ollama.enable = true;
       };
 
     altAddress =
-      { ... }:
       {
         services.ollama.enable = true;
         services.ollama.port = altPort;
       };
+
+    preload =
+      {
+        services.ollama.enable = true;
+        services.ollama.preloadModels = [
+          {
+            model = "tinydolphin";
+            hash = "sha256-Y4TJJ76Y3P0T00aoha2ldtXs2I6QHvMxNOUwp8KJmtY=";
+          }
+        ];
+      };
   };
 
   testScript = ''
@@ -42,6 +51,7 @@ in
     vms = [
       (cpu, ${toString mainPort}),
       (altAddress, ${toString altPort}),
+      (preload, ${toString mainPort}),
     ]
 
     start_all()
