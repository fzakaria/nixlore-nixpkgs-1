From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix: Install git if flake support is enabled
Date: Wed, 10 Jul 2024 04:17:01 +0000
Message-ID: <326020.patch.7162e2283f45@nixpkgs.nixlore.dev>
In-Reply-To: <326020@nixpkgs.nixlore.dev>
References: <326020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326020/commits/7162e2283f45ee019ad1d731f88d81722b6d89c2
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/nix.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
index b5fe0a3bd1ce..60bbde05d3e7 100644
--- a/nixos/modules/config/nix.nix
+++ b/nixos/modules/config/nix.nix
@@ -7,7 +7,7 @@
    - ./nix-remote-build.nix
    - nixos/modules/services/system/nix-daemon.nix
  */
-{ config, lib, pkgs, ... }:
+{ config, options, lib, pkgs, ... }:
 
 let
   inherit (lib)
@@ -30,6 +30,7 @@ let
     mkDefault
     mkIf
     mkOption
+    mkOverride
     mkRenamedOptionModuleWith
     optionalString
     optionals
@@ -386,5 +387,14 @@ in
         )
       );
     };
+
+    # Enable git if flake support is enabled
+    programs.git = let
+      hasFlakes = lib.elem "flakes" cfg.settings.experimental-features || lib.elem "flakes" cfg.settings.extra-experimental-features || config.nixpkgs.flake.source != null;
+    in mkIf hasFlakes ({
+      enable = mkOverride 1400 true; # mkOptionDefault is 1500, mkDefault is 1000
+    } // mkIf (options.programs.git.enable.highestPrio == 1400) {
+      package = pkgs.gitMinimal;
+    });
   };
 }
