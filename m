From: "Matt Perlman" <matt@seagem.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networkd: add dhcpServerConfig.PersistLeases option
Date: Sat, 30 Nov 2024 05:47:21 +0000
Message-ID: <360311.patch.8b4d73ad4c1f@nixpkgs.nixlore.dev>
In-Reply-To: <360311@nixpkgs.nixlore.dev>
References: <360311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360311/commits/8b4d73ad4c1f384ab3fe0ce0e0aeddaa856ace1f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PersistLeases was added to networkd version 256 (https://www.freedesktop.org/software/systemd/man/latest/systemd.network.html#PersistLeases=)

(cherry picked from commit 42ac7b2428fc0895ebf1809d62b9ef47a2686258)
---
 nixos/modules/system/boot/networkd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index 715425b0dc6d..2ddc42f4ff0e 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -1033,6 +1033,7 @@ let
           "BootServerName"
           "BootFilename"
           "IPv6OnlyPreferredSec"
+          "PersistLeases"
         ])
         (assertInt "PoolOffset")
         (assertMinimum "PoolOffset" 0)
@@ -1047,6 +1048,7 @@ let
         (assertValueOneOf "EmitRouter" boolValues)
         (assertValueOneOf "EmitTimezone" boolValues)
         (assertValueOneOf "BindToInterface" boolValues)
+        (assertValueOneOf "PersistLeases" boolValues)
       ];
 
       sectionIPv6SendRA = checkUnitConfig "IPv6SendRA" [
