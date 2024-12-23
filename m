From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Revert "nixis/uinput: use a fixed GID for the uinput group"
Date: Mon, 23 Dec 2024 05:52:04 +0000
Message-ID: <367563.patch.55e8064b0b19@nixpkgs.nixlore.dev>
In-Reply-To: <367563@nixpkgs.nixlore.dev>
References: <367563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367563/commits/55e8064b0b19834ac49cf7c20d2dcb42748b09c7
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 70119aa60f9e6b4fc129b34de481f1a79d47750b.
---
 nixos/modules/hardware/uinput.nix | 2 +-
 nixos/modules/misc/ids.nix        | 1 -
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/hardware/uinput.nix b/nixos/modules/hardware/uinput.nix
index 1845d9cfe565..0adc00e05f96 100644
--- a/nixos/modules/hardware/uinput.nix
+++ b/nixos/modules/hardware/uinput.nix
@@ -11,7 +11,7 @@ in
   config = lib.mkIf cfg.enable {
     boot.kernelModules = [ "uinput" ];
 
-    users.groups.uinput.gid = config.ids.gids.uinput;
+    users.groups.uinput = { };
 
     services.udev.extraRules = ''
       SUBSYSTEM=="misc", KERNEL=="uinput", MODE="0660", GROUP="uinput", OPTIONS+="static_node=uinput"
diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index d1347766420a..ca7fc9ebf8ad 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -683,7 +683,6 @@ in
       rstudio-server = 324;
       localtimed = 325;
       automatic-timezoned = 326;
-      uinput = 327;
       whisparr = 328;
 
       # When adding a gid, make sure it doesn't match an existing
