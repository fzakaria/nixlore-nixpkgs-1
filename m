From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-boot: give systemdBootBuilder a better name
Date: Tue, 16 Jul 2024 17:58:09 +0000
Message-ID: <327708.patch.0e5342f48a1d@nixpkgs.nixlore.dev>
In-Reply-To: <327708@nixpkgs.nixlore.dev>
References: <327708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327708/commits/0e5342f48a1de3a7e67a7b701c99de1471be08fa
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before it had twice a store hash which made nix store diff-closures
kinda ugly.
---
 nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index e73048dc2ecb..0a27237e18fd 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -22,6 +22,8 @@ let
   '';
 
   systemdBootBuilder = pkgs.substituteAll rec {
+    name = "systemd-boot";
+
     src = checkedSource;
 
     isExecutable = true;
