From: "Gabriella Gonzalez" <GenuineGabriella@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Move `config.assertions` to the correct place
Date: Sat, 17 Aug 2024 17:48:48 +0000
Message-ID: <335430.patch.d44b641262a3@nixpkgs.nixlore.dev>
In-Reply-To: <335430@nixpkgs.nixlore.dev>
References: <335430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335430/commits/d44b641262a3b98d17bd5d20e24b60c2840f851d
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has to be set at the top-level.  This makes the code a little bit
more complicated, but whatever.
---
 .../modules/virtualisation/oci-containers.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
index a6160e8c2349..e845a5ee3ca0 100644
--- a/nixos/modules/virtualisation/oci-containers.nix
+++ b/nixos/modules/virtualisation/oci-containers.nix
@@ -270,12 +270,6 @@ let
           '';
         };
       };
-
-      config.assertions = [
-        { assertion = config.imageFile == null || config.imageStream == null;
-          message = "You can only define one of imageFile and imageStream";
-        }
-      ];
     };
 
   isValidLogin = login: login.username != null && login.passwordFile != null && login.registry != null;
@@ -421,6 +415,19 @@ in {
   config = lib.mkIf (cfg.containers != {}) (lib.mkMerge [
     {
       systemd.services = mapAttrs' (n: v: nameValuePair "${cfg.backend}-${n}" (mkService n v)) cfg.containers;
+
+      assertions =
+        let
+          toAssertion = _: { imageFile, imageStream, ... }:
+            { assertion =
+                config.imageFile == null || config.imageStream == null;
+
+              message =
+                "You can only define one of imageFile and imageStream";
+            };
+
+        in
+          lib.mapAttrsToList toAssertion config.virtualisation.oci-containers;
     }
     (lib.mkIf (cfg.backend == "podman") {
       virtualisation.podman.enable = true;
