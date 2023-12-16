From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nixos/tests/common/resolver: fix BIND DNS zones
Date: Sat, 16 Dec 2023 11:33:23 +0000
Message-ID: <274704.patch.c3bff93e6dc4@nixpkgs.nixlore.dev>
In-Reply-To: <274704@nixpkgs.nixlore.dev>
References: <274704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274704/commits/c3bff93e6dc48e5503e6030d456809a5e66c8ae6
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, zones supposedly were list, now they are attributes.
We do the missed (?) migration.
---
 nixos/tests/common/resolver.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/common/resolver.nix b/nixos/tests/common/resolver.nix
index 4c3789d0abfa..af1c0352d4cc 100644
--- a/nixos/tests/common/resolver.nix
+++ b/nixos/tests/common/resolver.nix
@@ -34,7 +34,7 @@
       file = let
         addDot = zone: zone + lib.optionalString (!lib.hasSuffix "." zone) ".";
         mkNsdZoneNames = zones: map addDot (lib.attrNames zones);
-        mkBindZoneNames = zones: map (zone: addDot zone.name) zones;
+        mkBindZoneNames = zones: map addDot (lib.attrNames zones);
         getZones = cfg: mkNsdZoneNames cfg.services.nsd.zones
                      ++ mkBindZoneNames cfg.services.bind.zones;
 
