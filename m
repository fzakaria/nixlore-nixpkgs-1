From: "Farid Zakaria" <farid.m.zakaria@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: add MemoryAccounting
Date: Thu, 08 May 2025 17:57:16 +0000
Message-ID: <405313.patch.9891214af445@nixpkgs.nixlore.dev>
In-Reply-To: <405313@nixpkgs.nixlore.dev>
References: <405313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405313/commits/9891214af445ebe0a701ce005f062bd7461cbb3d
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed MemoryAccounting was missing when the option to enable accounting is enabled.

I'm having trouble on account of this using `MemoryMax` in my systemd units.
---
 nixos/modules/system/boot/systemd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 6ac7ff073e78..0e745524483b 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -649,6 +649,7 @@ in
             DefaultIOAccounting=yes
             DefaultBlockIOAccounting=yes
             DefaultIPAccounting=yes
+            MemoryAccounting=yes
           ''}
           DefaultLimitCORE=infinity
           ${optionalString (cfg.watchdog.device != null) ''
