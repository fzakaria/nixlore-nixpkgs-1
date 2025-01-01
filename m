From: "Johan Thomsen" <write@ownrisk.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/strongswan: add option 'extraCharonSettings'
Date: Wed, 01 Jan 2025 23:22:24 +0000
Message-ID: <370067.patch.8112f3a8815d@nixpkgs.nixlore.dev>
In-Reply-To: <370067@nixpkgs.nixlore.dev>
References: <370067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370067/commits/8112f3a8815d63f320e6142750eb69f6bee34f09
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/strongswan.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/nixos/modules/services/networking/strongswan.nix b/nixos/modules/services/networking/strongswan.nix
index 5144a0c4e034..03d45eee4f26 100644
--- a/nixos/modules/services/networking/strongswan.nix
+++ b/nixos/modules/services/networking/strongswan.nix
@@ -69,6 +69,7 @@ let
             secrets_file = ${secretsFile}
           }
         }
+        ${concatStringsSep "\n" (mapAttrsToList (n: v: "${n} = \"${v}\"") cfg.extraCharonSettings)}
       }
 
       starter {
@@ -166,6 +167,18 @@ in
         {option}`managePlugins` is true.
       '';
     };
+
+    extraCharonSettings = lib.mkOption {
+      type = types.attrsOf types.str;
+      default = { };
+      example = {
+        install_routes = "no";
+        install_virtual_ip = "no";
+      };
+      description = ''
+        Extra configuration to include in the charon section of strongswan.conf.
+      '';
+    };
   };
 
   config =
