From: "Gary Guo" <gary@garyguo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/freeradius: fix radius group
Date: Mon, 06 Nov 2023 01:10:27 +0000
Message-ID: <265762.patch.162f0719e941@nixpkgs.nixlore.dev>
In-Reply-To: <265762@nixpkgs.nixlore.dev>
References: <265762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265762/commits/162f0719e9411506249ed2fa20f4d391f94789de
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A group must be selected since it no longer defaults to nogroup
---
 nixos/modules/services/networking/freeradius.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/freeradius.nix b/nixos/modules/services/networking/freeradius.nix
index 67770f2027e9..19e5b0af1c9d 100644
--- a/nixos/modules/services/networking/freeradius.nix
+++ b/nixos/modules/services/networking/freeradius.nix
@@ -74,7 +74,9 @@ in
         /*uid = config.ids.uids.radius;*/
         description = "Radius daemon user";
         isSystemUser = true;
+        groups = "radius";
       };
+      groups.radius = {};
     };
 
     systemd.services.freeradius = freeradiusService cfg;
