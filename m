From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/multipath: Fix multipath root.
Date: Wed, 25 Oct 2023 19:48:13 +0000
Message-ID: <263417.patch.7029a335f0ae@nixpkgs.nixlore.dev>
In-Reply-To: <263417@nixpkgs.nixlore.dev>
References: <263417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263417/commits/7029a335f0ae7659c67ceb2d5021e1580872f305
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/multipath.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/multipath.nix b/nixos/modules/services/networking/multipath.nix
index a987e93c3931..ffe21db1c58e 100644
--- a/nixos/modules/services/networking/multipath.nix
+++ b/nixos/modules/services/networking/multipath.nix
@@ -548,6 +548,8 @@ in {
     # to display the multipath mappings in the output of `journalctl -b`.
     boot.initrd.kernelModules = [ "dm-multipath" "dm-service-time" ];
     boot.initrd.postDeviceCommands = ''
+      mkdir -p ${builtins.storeDir}/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-${cfg.package.name}/lib/
+      ln -s $extraUtils/lib/multipath ${builtins.storeDir}/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-${cfg.package.name}/lib/multipath
       modprobe -a dm-multipath dm-service-time
       multipathd -s
       (set -x && sleep 1 && multipath -ll)
