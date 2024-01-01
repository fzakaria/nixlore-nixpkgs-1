From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/installation-device: remove warning about mdadm
Date: Mon, 01 Jan 2024 18:40:41 +0000
Message-ID: <278117.patch.96b2ad832f75@nixpkgs.nixlore.dev>
In-Reply-To: <278117@nixpkgs.nixlore.dev>
References: <278117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278117/commits/96b2ad832f750c8c3f95787eae7b2a5c455cc193
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 953752738923f68b041e0630b048c37ee9ffef8d)
---
 nixos/modules/profiles/installation-device.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
index 52750cd472da..58f07b050b5c 100644
--- a/nixos/modules/profiles/installation-device.nix
+++ b/nixos/modules/profiles/installation-device.nix
@@ -105,6 +105,8 @@ with lib;
       ];
 
     boot.swraid.enable = true;
+    # remove warning about unset mail
+    boot.swraid.mdadmConf = "PROGRAM ${pkgs.coreutils}/bin/true";
 
     # Show all debug messages from the kernel but don't log refused packets
     # because we have the firewall enabled. This makes installs from the
