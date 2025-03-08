From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nixpkgs-flake: pass full flake to registry if possible
Date: Sat, 08 Mar 2025 00:31:32 +0000
Message-ID: <388090.patch.60f489f4b8f9@nixpkgs.nixlore.dev>
In-Reply-To: <388090@nixpkgs.nixlore.dev>
References: <388090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388090/commits/60f489f4b8f9f9ffe8b6aedd3d24de646e785387
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of at least Nix 2.24, it seems Flake path inputs passed without a NAR
hash may be re-copied to the store. Using the
`nix.registry.<name>.flake` option over `nix.registry.<name>.to` allows
us to pass the hash of our own Flake and avoid this problem by default
---
 flake.nix                            |  6 +++---
 nixos/modules/misc/nixpkgs-flake.nix | 32 +++++++++++++++++++++-------
 2 files changed, 27 insertions(+), 11 deletions(-)

diff --git a/flake.nix b/flake.nix
index 83ae9decf803..324d1b07c537 100644
--- a/flake.nix
+++ b/flake.nix
@@ -72,9 +72,9 @@
                 #
                 # See: failed attempt to make pkgs.path not copy when using flakes:
                 # https://github.com/NixOS/nixpkgs/pull/153594#issuecomment-1023287913
-                ({ config, pkgs, lib, ... }: {
-                  config.nixpkgs.flake.source = self.outPath;
-                })
+                {
+                  config.nixpkgs.flake.source = self;
+                }
               ];
             } // builtins.removeAttrs args [ "modules" ]
           );
diff --git a/nixos/modules/misc/nixpkgs-flake.nix b/nixos/modules/misc/nixpkgs-flake.nix
index 912f7a11fa36..cef2c276e80a 100644
--- a/nixos/modules/misc/nixpkgs-flake.nix
+++ b/nixos/modules/misc/nixpkgs-flake.nix
@@ -1,8 +1,6 @@
 {
   config,
-  options,
   lib,
-  pkgs,
   ...
 }:
 let
@@ -16,10 +14,23 @@ in
       # to gracefully come through the interface in discussion with @roberth.
       #
       # See: https://github.com/NixOS/nixpkgs/pull/278522#discussion_r1460292639
-      type = lib.types.nullOr (lib.types.either lib.types.str lib.types.path);
+      #
+      # In even newer Nix versions, (path) Flake inputs may be needlessly copied when
+      # not referenced with a NAR hash. We use this if available, and gracefully fallback
+      # to the previous behavior otherwise
+      #
+      # TODO: Enforce this in 25.11?
+      # See: https://discourse.nixos.org/t/nix-copying-a-store-path-into-the-store/60409
+      type = lib.types.nullOr (
+        lib.types.oneOf [
+          lib.types.str
+          lib.types.path
+          (lib.types.lazyAttrsOf lib.types.raw)
+        ]
+      );
 
       default = null;
-      defaultText = "if (using nixpkgsFlake.lib.nixosSystem) then self.outPath else null";
+      defaultText = "if (using nixpkgsFlake.lib.nixosSystem) then self else null";
 
       example = ''builtins.fetchTarball { name = "source"; sha256 = "${lib.fakeHash}"; url = "https://github.com/nixos/nixpkgs/archive/somecommit.tar.gz"; }'';
 
@@ -92,10 +103,15 @@ in
         ];
       }
       (lib.mkIf cfg.setFlakeRegistry {
-        nix.registry.nixpkgs.to = lib.mkDefault {
-          type = "path";
-          path = cfg.source;
-        };
+        nix.registry.nixpkgs = lib.mkDefault (
+          if (lib.hasAttr "narHash" cfg.source) then
+            { flake = cfg.source; }
+          else
+            {
+              type = "path";
+              path = cfg.source;
+            }
+        );
       })
       (lib.mkIf cfg.setNixPath {
         # N.B. This does not include nixos-config in NIX_PATH unlike modules/config/nix-channel.nix
