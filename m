From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/sssd: Enable nss netgroup lookups
Date: Mon, 06 May 2024 18:14:20 +0000
Message-ID: <309612.patch.194aa2f97e1a@nixpkgs.nixlore.dev>
In-Reply-To: <309612@nixpkgs.nixlore.dev>
References: <309612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309612/commits/194aa2f97e1a67bbd8c31422bfad86af108573aa
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/sssd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/sssd.nix b/nixos/modules/services/misc/sssd.nix
index d50472aef2de..5d30cb42ab99 100644
--- a/nixos/modules/services/misc/sssd.nix
+++ b/nixos/modules/services/misc/sssd.nix
@@ -132,6 +132,7 @@ in {
         passwd = [ "sss" ];
         services = [ "sss" ];
         shadow = [ "sss" ];
+        netgroup = [ "sss" ];
       };
       services.dbus.packages = [ pkgs.sssd ];
     })
