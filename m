From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/snapserver: restart the systemd service on failure
Date: Tue, 19 Nov 2024 14:08:41 +0000
Message-ID: <357278.patch.97639a57901a@nixpkgs.nixlore.dev>
In-Reply-To: <357278@nixpkgs.nixlore.dev>
References: <357278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357278/commits/97639a57901ac091a16c7a32ad663ccd32437b4e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7031d0fdd0c5d5075bffa40e7fbb8abf8391987d)
---
 nixos/modules/services/audio/snapserver.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/audio/snapserver.nix b/nixos/modules/services/audio/snapserver.nix
index 189923f0ed96..678a916f2d3a 100644
--- a/nixos/modules/services/audio/snapserver.nix
+++ b/nixos/modules/services/audio/snapserver.nix
@@ -297,6 +297,7 @@ in {
         ProtectKernelTunables = true;
         ProtectControlGroups = true;
         ProtectKernelModules = true;
+        Restart = "on-failure";
         RestrictAddressFamilies = "AF_INET AF_INET6 AF_UNIX AF_NETLINK";
         RestrictNamespaces = true;
         RuntimeDirectory = name;
