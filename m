From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] amazon-init: include the general system's software and wrappers in PATH
Date: Wed, 02 Oct 2024 14:12:45 +0000
Message-ID: <345933.patch.b1d27e132294@nixpkgs.nixlore.dev>
In-Reply-To: <345933@nixpkgs.nixlore.dev>
References: <345933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345933/commits/b1d27e13229408717e5c1d1511a7f0194d923bdf
X-GitHub-Login: BlankParticle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is surprising that software which was installed by the user at AMI
generation time isn't available to a script run over user data by
default.

When authoring user data to execute at startup, users will now have
more predictable access to baked-in software instead of an extremely
bare-minimum set currently there.

(cherry picked from commit 76b614be3994c6c1fa054d1b4cc8b3ad72d79c3e)
---
 nixos/modules/virtualisation/amazon-init.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/virtualisation/amazon-init.nix b/nixos/modules/virtualisation/amazon-init.nix
index 612f6c5bc765..1a65686af37c 100644
--- a/nixos/modules/virtualisation/amazon-init.nix
+++ b/nixos/modules/virtualisation/amazon-init.nix
@@ -75,6 +75,11 @@ in {
       after = [ "multi-user.target" ];
       requires = [ "network-online.target" ];
 
+      path = [
+        "/run/wrappers"
+        "/run/current-system/sw"
+      ];
+
       restartIfChanged = false;
       unitConfig.X-StopOnRemoval = false;
 
