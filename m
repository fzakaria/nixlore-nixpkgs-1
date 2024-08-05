From: "harrys522" <hsackman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] ensure nix path is available to systemd
Date: Mon, 05 Aug 2024 04:07:22 +0000
Message-ID: <332392.patch.241522411746@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/241522411746f2de926d78cf4407a6833b025ac7
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 repo/modules/services/openmesh/xnode/admin.nix | 1 +
 systems/netboot.nix                            | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/repo/modules/services/openmesh/xnode/admin.nix b/repo/modules/services/openmesh/xnode/admin.nix
index 343eb41f153a..97d550a2b656 100644
--- a/repo/modules/services/openmesh/xnode/admin.nix
+++ b/repo/modules/services/openmesh/xnode/admin.nix
@@ -75,6 +75,7 @@ in
         RestrictNamespaces = true;
         RestrictRealtime = true;
         SystemCallArchitectures = "native";
+        Environment="NIX_PATH=nixpkgs=flake:nixpkgs:/nix/var/nix/profiles/per-user/root/channels";
       };
     };
 
diff --git a/systems/netboot.nix b/systems/netboot.nix
index f512f3b68ccc..c52ec304aac8 100644
--- a/systems/netboot.nix
+++ b/systems/netboot.nix
@@ -1,5 +1,6 @@
 { inputs, ... }@flakeContext:
 let
+  pkgs = inputs.nixpkgs;
   netboot = { config, lib, pkgs, ... }: {
     imports = [
       ../repo/modules/services/openmesh/xnode/admin.nix
@@ -46,6 +47,7 @@ let
                                 nix.settings.experimental-features = [ "nix-command" "flakes" ];
                                 nix.settings.trusted-users = [ "root" "xnode" "openmesh-xnode-admin" ];
                                 boot.loader.grub.enable=false;
+                                nixpkgs.config.allowUnfree = true;
                                 services.openmesh.xnode.admin = {
                                   enable = true;
                                   remoteDir = "https://dpl-backend-staging.up.railway.app/xnodes/functions";
