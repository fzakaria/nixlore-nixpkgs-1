From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kresd: don't explicitly set group id
Date: Mon, 02 Jun 2025 20:21:26 +0000
Message-ID: <413360.patch.2ce1d06baf33@nixpkgs.nixlore.dev>
In-Reply-To: <413360@nixpkgs.nixlore.dev>
References: <413360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413360/commits/2ce1d06baf33806ab9d32ceb38ac0534fe8f3dec
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

null is the default, but setting it explicitly rather than relying on
the default results in collisions if users want to set their own gid.
Requiring mkForce here shouldn't be necessary when the module doesn't
specifically rely on the auto-allocation behaviour.

Change-Id: Ia541ac4e9c4d85b240386049b9947c607674a2f5
---
 nixos/modules/services/networking/kresd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/kresd.nix b/nixos/modules/services/networking/kresd.nix
index c93b591701a7..c203aea84df3 100644
--- a/nixos/modules/services/networking/kresd.nix
+++ b/nixos/modules/services/networking/kresd.nix
@@ -144,7 +144,7 @@ in
       group = "knot-resolver";
       description = "Knot-resolver daemon user";
     };
-    users.groups.knot-resolver.gid = null;
+    users.groups.knot-resolver = { };
 
     systemd.packages = [ cfg.package ]; # the units are patched inside the package a bit
 
