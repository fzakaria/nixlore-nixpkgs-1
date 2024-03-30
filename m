From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Avoid `substituteAll` in nixos/maintainers/scripts/lxd/lxd-container-image.nix
Date: Sat, 30 Mar 2024 21:54:17 +0000
Message-ID: <300329.patch.025d23d99a6f@nixpkgs.nixlore.dev>
In-Reply-To: <300329@nixpkgs.nixlore.dev>
References: <300329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300329/commits/025d23d99a6f9e36828c9c4bb9b1627b24440352
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/maintainers/scripts/lxd/lxd-container-image.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/maintainers/scripts/lxd/lxd-container-image.nix b/nixos/maintainers/scripts/lxd/lxd-container-image.nix
index 930ab34af385..98350fb18e83 100644
--- a/nixos/maintainers/scripts/lxd/lxd-container-image.nix
+++ b/nixos/maintainers/scripts/lxd/lxd-container-image.nix
@@ -14,9 +14,9 @@
 
   # copy the config for nixos-rebuild
   system.activationScripts.config = let
-    config = pkgs.substituteAll {
+    config = pkgs.substitute {
       src = ./lxd-container-image-inner.nix;
-      stateVersion = lib.trivial.release;
+      substitutions = [ "--subst-var-by" "stateVersion" lib.trivial.release ];
     };
   in ''
     if [ ! -e /etc/nixos/configuration.nix ]; then
