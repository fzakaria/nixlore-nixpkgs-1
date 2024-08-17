From: "Gabriella Gonzalez" <GenuineGabriella@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] More fixes to `config.assertions`
Date: Sat, 17 Aug 2024 17:48:50 +0000
Message-ID: <335430.patch.3bdaf3e3d1c1@nixpkgs.nixlore.dev>
In-Reply-To: <335430@nixpkgs.nixlore.dev>
References: <335430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335430/commits/3bdaf3e3d1c17841bf3ade17ae667581836f8fd6
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

… now that I've had a chance to actually test-drive it
---
 nixos/modules/virtualisation/oci-containers.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
index a5b209f064b8..1e71c549114b 100644
--- a/nixos/modules/virtualisation/oci-containers.nix
+++ b/nixos/modules/virtualisation/oci-containers.nix
@@ -419,15 +419,13 @@ in {
       assertions =
         let
           toAssertion = _: { imageFile, imageStream, ... }:
-            { assertion =
-                config.imageFile == null || config.imageStream == null;
+            { assertion = imageFile == null || imageStream == null;
 
-              message =
-                "You can only define one of imageFile and imageStream";
+              message = "You can only define one of imageFile and imageStream";
             };
 
         in
-          lib.mapAttrsToList toAssertion config.virtualisation.oci-containers;
+          lib.mapAttrsToList toAssertion cfg.containers;
     }
     (lib.mkIf (cfg.backend == "podman") {
       virtualisation.podman.enable = true;
