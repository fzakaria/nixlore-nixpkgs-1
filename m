From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openstack-config: remove hardcoded default password for the root account
Date: Fri, 16 Aug 2024 18:30:41 +0000
Message-ID: <335179.patch.4840d506244e@nixpkgs.nixlore.dev>
In-Reply-To: <335179@nixpkgs.nixlore.dev>
References: <335179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335179/commits/4840d506244e2703387829b8b68d183a0b478e4c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 66c027584373426c3d8707ec4933485ab4043289)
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
 
