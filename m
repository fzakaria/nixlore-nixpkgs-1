From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Avoid `substituteAll` in nixos/maintainers/scripts/lxd/lxd-virtual-machine-image.nix
Date: Sat, 30 Mar 2024 21:54:18 +0000
Message-ID: <300329.patch.20bcf38f44ac@nixpkgs.nixlore.dev>
In-Reply-To: <300329@nixpkgs.nixlore.dev>
References: <300329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300329/commits/20bcf38f44ac11b16c8a14b1be8f5aa94b109372
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/maintainers/scripts/lxd/lxd-virtual-machine-image.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/maintainers/scripts/lxd/lxd-virtual-machine-image.nix b/nixos/maintainers/scripts/lxd/lxd-virtual-machine-image.nix
index bbbdd1f3fa17..1f02ed714348 100644
--- a/nixos/maintainers/scripts/lxd/lxd-virtual-machine-image.nix
+++ b/nixos/maintainers/scripts/lxd/lxd-virtual-machine-image.nix
@@ -14,9 +14,9 @@
 
   # copy the config for nixos-rebuild
   system.activationScripts.config = let
-    config = pkgs.substituteAll {
+    config = pkgs.substitute {
       src = ./lxd-virtual-machine-image-inner.nix;
-      stateVersion = lib.trivial.release;
+      substitutions = [ "--subst-var-by" "stateVersion" lib.trivial.release ];
     };
   in ''
     if [ ! -e /etc/nixos/configuration.nix ]; then
