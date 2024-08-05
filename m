From: "Erik Skytthe" <ers@dbc.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/docker: remove devicemapper from the list of options.virtualisation.docker.storageDriver
Date: Mon, 05 Aug 2024 13:07:47 +0000
Message-ID: <332478.patch.59d02f0e9e2d@nixpkgs.nixlore.dev>
In-Reply-To: <332478@nixpkgs.nixlore.dev>
References: <332478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332478/commits/59d02f0e9e2d142ff3ec7ebd5474064e490d8af2
X-GitHub-Login: eskytthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/docker.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
index 5ffec126d8f0..581fcdd2ae9a 100644
--- a/nixos/modules/virtualisation/docker.nix
+++ b/nixos/modules/virtualisation/docker.nix
@@ -87,7 +87,7 @@ in
 
     storageDriver =
       mkOption {
-        type = types.nullOr (types.enum ["aufs" "btrfs" "devicemapper" "overlay" "overlay2" "zfs"]);
+        type = types.nullOr (types.enum ["aufs" "btrfs"  "overlay" "overlay2" "zfs"]);
         default = null;
         description = ''
             This option determines which Docker
