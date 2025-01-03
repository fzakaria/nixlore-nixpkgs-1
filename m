From: "sund3RRR" <evenquantity@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu-ga: fix missing 'passwd' executable
Date: Fri, 03 Jan 2025 09:46:52 +0000
Message-ID: <370546.patch.c353a9646825@nixpkgs.nixlore.dev>
In-Reply-To: <370546@nixpkgs.nixlore.dev>
References: <370546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370546/commits/c353a964682554c8318ac79ff1309fa115124ccd
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/qemu-guest-agent.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/virtualisation/qemu-guest-agent.nix b/nixos/modules/virtualisation/qemu-guest-agent.nix
index 9f12177922be..243d58a6790c 100644
--- a/nixos/modules/virtualisation/qemu-guest-agent.nix
+++ b/nixos/modules/virtualisation/qemu-guest-agent.nix
@@ -30,6 +30,7 @@ in
 
       systemd.services.qemu-guest-agent = {
         description = "Run the QEMU Guest Agent";
+        path = [ pkgs.shadow ];
         serviceConfig = {
           ExecStart = "${cfg.package}/bin/qemu-ga --statedir /run/qemu-ga";
           Restart = "always";
