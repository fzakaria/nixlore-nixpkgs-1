From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd/initrd: disable emergency mode if there are no actions possible
Date: Tue, 19 Mar 2024 16:54:49 +0000
Message-ID: <297222.patch.2b55567fc191@nixpkgs.nixlore.dev>
In-Reply-To: <297222@nixpkgs.nixlore.dev>
References: <297222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297222/commits/2b55567fc19157e2370e7515dc8d9b92019802c4
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/initrd.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index 7a4648b45612..a4ce3c4965e9 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -584,5 +584,8 @@ in {
         serviceConfig.Type = "oneshot";
       };
     };
+
+    # disable emergency mode if the user cannot interact with it
+    systemd.enableEmergencyMode = lib.mkIf (cfg.emergencyAccess == false) false;
   };
 }
