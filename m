From: "Matt Perlman" <matt@seagem.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networkd: add dhcpServerConfig.PersistLeases option
Date: Sat, 02 Nov 2024 18:09:00 +0000
Message-ID: <353189.patch.42ac7b2428fc@nixpkgs.nixlore.dev>
In-Reply-To: <353189@nixpkgs.nixlore.dev>
References: <353189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353189/commits/42ac7b2428fc0895ebf1809d62b9ef47a2686258
X-GitHub-Login: mperlman1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PersistLeases was added to networkd version 256 (https://www.freedesktop.org/software/systemd/man/latest/systemd.network.html#PersistLeases=)
---
 nixos/modules/system/boot/networkd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index 130d6098b1e2..94843747ea9d 100644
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
