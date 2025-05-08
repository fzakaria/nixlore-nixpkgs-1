From: "wanderer" <martin@becze.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipfs-cluster service: regenerate config on change
Date: Thu, 08 May 2025 12:30:56 +0000
Message-ID: <405222.patch.23c867072d5f@nixpkgs.nixlore.dev>
In-Reply-To: <405222@nixpkgs.nixlore.dev>
References: <405222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405222/commits/23c867072d5f9f0571f41c95382f68589d52f0e3
X-GitHub-Login: wanderer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added -f option to force overwriting the config when generating it. With out this future change to the service module will not end up in the config, since it wont be written
---
 nixos/modules/services/network-filesystems/ipfs-cluster.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
index 4e7db74930cb..933133743eed 100644
--- a/nixos/modules/services/network-filesystems/ipfs-cluster.nix
+++ b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
@@ -88,7 +88,7 @@ in
 
       serviceConfig = {
         ExecStart = [
-          "${lib.getExe' pkgs.ipfs-cluster "ipfs-cluster-service"} init --consensus ${cfg.consensus} ${initFlags}"
+          "${lib.getExe' pkgs.ipfs-cluster "ipfs-cluster-service"} init --consensus ${cfg.consensus} ${initFlags} -f"
         ];
         Type = "oneshot";
         RemainAfterExit = true;
