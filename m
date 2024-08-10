From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixis/uinput: use a fixed GID for the uinput group
Date: Sat, 10 Aug 2024 19:34:03 +0000
Message-ID: <333762.patch.70119aa60f9e@nixpkgs.nixlore.dev>
In-Reply-To: <333762@nixpkgs.nixlore.dev>
References: <333762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333762/commits/70119aa60f9e6b4fc129b34de481f1a79d47750b
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/uinput.nix | 2 +-
 nixos/modules/misc/ids.nix        | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/uinput.nix b/nixos/modules/hardware/uinput.nix
index 6a55203b14e6..1845d9cfe565 100644
--- a/nixos/modules/hardware/uinput.nix
+++ b/nixos/modules/hardware/uinput.nix
@@ -11,7 +11,7 @@ in
   config = lib.mkIf cfg.enable {
     boot.kernelModules = [ "uinput" ];
 
-    users.groups.uinput = {};
+    users.groups.uinput.gid = config.ids.gids.uinput;
 
     services.udev.extraRules = ''
       SUBSYSTEM=="misc", KERNEL=="uinput", MODE="0660", GROUP="uinput", OPTIONS+="static_node=uinput"
diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index f3af6d8e79b7..ed016b552edc 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -665,6 +665,7 @@ in
       rstudio-server = 324;
       localtimed = 325;
       automatic-timezoned = 326;
+      uinput = 327;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
