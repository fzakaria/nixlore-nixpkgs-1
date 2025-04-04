From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hardware.bluetooth: fix configuration directory mode
Date: Fri, 04 Apr 2025 14:07:15 +0000
Message-ID: <396044.patch.410e151ba4b8@nixpkgs.nixlore.dev>
In-Reply-To: <396044@nixpkgs.nixlore.dev>
References: <396044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396044/commits/410e151ba4b8052bd0f292ab8b5edbed3833e233
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bluetooth.service: ConfigurationDirectory 'bluetooth' already exists but
the mode is different. (File system: 755 ConfigurationDirectoryMode:
555)
---
 nixos/modules/services/hardware/bluetooth.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/hardware/bluetooth.nix b/nixos/modules/services/hardware/bluetooth.nix
index d8907d554d33..518c129dc405 100644
--- a/nixos/modules/services/hardware/bluetooth.nix
+++ b/nixos/modules/services/hardware/bluetooth.nix
@@ -151,6 +151,7 @@ in
               CapabilityBoundingSet = [
                 "CAP_NET_BIND_SERVICE" # sockets and tethering
               ];
+              ConfigurationDirectoryMode = "0755";
               NoNewPrivileges = true;
               RestrictNamespaces = true;
               ProtectControlGroups = true;
