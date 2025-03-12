From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/flashprog: Enable libjaylink and libftdi modules
Date: Wed, 12 Mar 2025 20:13:31 +0000
Message-ID: <389346.patch.350127c4e7bc@nixpkgs.nixlore.dev>
In-Reply-To: <389346@nixpkgs.nixlore.dev>
References: <389346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389346/commits/350127c4e7bcaffaafa477096c7ccaa69705c27f
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

flashprog uses the libraries libjaylink and libftdi. So in order for
flashprog to work properly for non-privileged users, enable their
related NixOS modules which enable several udev rules for devices used
by flashprog.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/programs/flashprog.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/programs/flashprog.nix b/nixos/modules/programs/flashprog.nix
index d7529575a3d3..89671fba08f3 100644
--- a/nixos/modules/programs/flashprog.nix
+++ b/nixos/modules/programs/flashprog.nix
@@ -20,6 +20,8 @@ in
   config = lib.mkIf cfg.enable {
     services.udev.packages = [ cfg.package ];
     environment.systemPackages = [ cfg.package ];
+    hardware.libjaylink.enable = true;
+    hardware.libftdi.enable = true;
   };
 
   meta.maintainers = with lib.maintainers; [ felixsinger ];
