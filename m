From: "DSeeLP" <46624152+DSeeLP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] podman: move iptables to `virtualisation.podman.extraPackages`
Date: Tue, 17 Dec 2024 09:34:18 +0000
Message-ID: <365847.patch.57f735a19b2a@nixpkgs.nixlore.dev>
In-Reply-To: <365847@nixpkgs.nixlore.dev>
References: <365847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365847/commits/57f735a19b2a24db459ea13fe79e0a372fe6d54e
X-GitHub-Login: DSeeLP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/podman/default.nix | 1 +
 pkgs/by-name/po/podman/package.nix              | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
index 62bf38e31b18..72fd61134ad8 100644
--- a/nixos/modules/virtualisation/podman/default.nix
+++ b/nixos/modules/virtualisation/podman/default.nix
@@ -232,6 +232,7 @@ in
       # containers cannot reach aardvark-dns otherwise
       networking.firewall.interfaces.${network_interface}.allowedUDPPorts = lib.mkIf dns_enabled [ 53 ];
 
+      virtualisation.podman.extraPackages = [ pkgs.iptables ];
       virtualisation.containers = {
         enable = true; # Enable common /etc/containers configuration
         containersConf.settings = {
diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
index 34170da7994f..27705ccd4366 100644
--- a/pkgs/by-name/po/podman/package.nix
+++ b/pkgs/by-name/po/podman/package.nix
@@ -25,7 +25,6 @@
   extraRuntimes ? lib.optionals stdenv.hostPlatform.isLinux [ runc ], # e.g.: runc, gvisor, youki
   fuse-overlayfs,
   util-linuxMinimal,
-  iptables,
   iproute2,
   catatonit,
   gvproxy,
@@ -43,7 +42,6 @@ let
     lib.optionals stdenv.hostPlatform.isLinux [
       fuse-overlayfs
       util-linuxMinimal
-      iptables
       iproute2
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
