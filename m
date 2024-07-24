From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/installer: ship only one mbrola voice per language
Date: Wed, 24 Jul 2024 13:11:03 +0000
Message-ID: <329650.patch.780f766675be@nixpkgs.nixlore.dev>
In-Reply-To: <329650@nixpkgs.nixlore.dev>
References: <329650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329650/commits/780f766675be7ddab2523f69e23181052440b754
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reduces the size of mbrola-voices by 387M (647M -> 260M) for all
installers that ship with speechd, to make sure that they fit the output
limits of hydra while not compromising too much on accessbility.
---
 .../installer/cd-dvd/installation-cd-graphical-base.nix  | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
index 4a00c52916f6..fff0407cf576 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
@@ -66,4 +66,13 @@ with lib;
     glxinfo
   ];
 
+  nixpkgs.overlays = [
+    (self: super: {
+      mbrola-voices = super.mbrola-voices.override {
+        # only ship with one voice per language
+        languages = [ "*1" ];
+      };
+    })
+  ];
+
 }
