From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openstack-config: remove hardcoded default password for the root account
Date: Fri, 19 Jul 2024 21:21:41 +0000
Message-ID: <328532.patch.66c027584373@nixpkgs.nixlore.dev>
In-Reply-To: <328532@nixpkgs.nixlore.dev>
References: <328532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328532/commits/66c027584373426c3d8707ec4933485ab4043289
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/openstack-config.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/virtualisation/openstack-config.nix b/nixos/modules/virtualisation/openstack-config.nix
index 0ef7a3b50106..e522f5218a75 100644
--- a/nixos/modules/virtualisation/openstack-config.nix
+++ b/nixos/modules/virtualisation/openstack-config.nix
@@ -63,8 +63,6 @@ in
       settings.PasswordAuthentication = mkDefault false;
     };
 
-    users.users.root.initialPassword = "foobar";
-
     # Enable the serial console on tty1
     systemd.services."serial-getty@tty1".enable = true;
 
