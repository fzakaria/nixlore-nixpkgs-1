From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hostapd: fix hostapd_cli
Date: Wed, 12 Mar 2025 10:22:55 +0000
Message-ID: <389181.patch.046301018933@nixpkgs.nixlore.dev>
In-Reply-To: <389181@nixpkgs.nixlore.dev>
References: <389181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389181/commits/0463010189335ed96aa65721bfcd6b85fb2ccd80
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/hostapd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
index 28dd6db874bc..9bf9f1a4c3a0 100644
--- a/nixos/modules/services/networking/hostapd.nix
+++ b/nixos/modules/services/networking/hostapd.nix
@@ -1447,7 +1447,7 @@ in
         DeviceAllow = "/dev/rfkill rw";
         NoNewPrivileges = true;
         PrivateUsers = false; # hostapd requires true root access.
-        PrivateTmp = true;
+        PrivateTmp = false; # hostapd_cli opens a socket in /tmp
         ProtectClock = true;
         ProtectControlGroups = true;
         ProtectHome = true;
