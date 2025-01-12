From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/top-level: add system.build.usingFlakes option
Date: Sun, 12 Jan 2025 14:30:30 +0000
Message-ID: <373201.patch.43f991bf669b@nixpkgs.nixlore.dev>
In-Reply-To: <373201@nixpkgs.nixlore.dev>
References: <373201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373201/commits/43f991bf669ba01c333dbd1ece59f6258c2a9ac7
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option can be used by other NixOS modules to detect whether the
system is being built from a flake.
---
 flake.nix                                     | 1 +
 nixos/modules/misc/nixpkgs-pin.nix            | 2 +-
 nixos/modules/system/activation/top-level.nix | 6 ++++++
 3 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/flake.nix b/flake.nix
index 25d3f1dd3323..71ed9a200b91 100644
--- a/flake.nix
+++ b/flake.nix
@@ -72,6 +72,7 @@
                 # https://github.com/NixOS/nixpkgs/pull/153594#issuecomment-1023287913
                 ({ config, pkgs, lib, ... }: {
                   config.nixpkgs.source = self.outPath;
+                  config.system.build.usingFlakes = true;
                 })
               ];
             } // builtins.removeAttrs args [ "modules" ]
diff --git a/nixos/modules/misc/nixpkgs-pin.nix b/nixos/modules/misc/nixpkgs-pin.nix
index de29977fe859..1ec999902145 100644
--- a/nixos/modules/misc/nixpkgs-pin.nix
+++ b/nixos/modules/misc/nixpkgs-pin.nix
@@ -7,7 +7,7 @@
 }:
 let
   cfg = config.nixpkgs;
-  usingFlakes = lib ? nixosSystem;
+  usingFlakes = config.system.build.usingFlakes;
 in
 {
 
diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 3c42e6c04a48..cfd1dceaabfd 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -145,6 +145,12 @@ in
           You can read this path in a custom deployment tool for example.
         '';
       };
+      usingFlakes = mkOption {
+        type = types.bool;
+        default = false;
+        readOnly = true;
+        description = "Whether the NixOS system is being built using flakes.";
+      };
     };
 
 
