From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] nixos/hostapd: fix hostapd_cli
Date: Thu, 13 Mar 2025 03:20:04 +0000
Message-ID: <389421.patch.e7b31f0140df@nixpkgs.nixlore.dev>
In-Reply-To: <389421@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421/commits/e7b31f0140df1c416989f7ee2405b2ea6f888f8f
X-GitHub-Login: sandptel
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
