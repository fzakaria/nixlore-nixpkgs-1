From: "Brendan Golden" <git_laptop@brendan.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] nixos/proxmox-lxc: allow importing module without activation, for used in mixed machine clusters
Date: Tue, 30 Jul 2024 01:32:40 +0000
Message-ID: <330985.patch.f879790bc1a0@nixpkgs.nixlore.dev>
In-Reply-To: <330985@nixpkgs.nixlore.dev>
References: <330985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330985/commits/f879790bc1a0341a4b0a9d0634a3c89cbcc2441d
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c20f3b70abe262daa3eaad9c4a79cb0ddc70e9f2)
---
 nixos/modules/virtualisation/proxmox-lxc.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/proxmox-lxc.nix b/nixos/modules/virtualisation/proxmox-lxc.nix
index 9b9f99e5b817..ae73f248c64b 100644
--- a/nixos/modules/virtualisation/proxmox-lxc.nix
+++ b/nixos/modules/virtualisation/proxmox-lxc.nix
@@ -4,6 +4,11 @@ with lib;
 
 {
   options.proxmoxLXC = {
+    enable = mkOption {
+      default = true;
+      type = types.bool;
+      description = lib.mdDoc "Whether to enable the Proxmox VE LXC module.";
+    };
     privileged = mkOption {
       type = types.bool;
       default = false;
@@ -35,7 +40,7 @@ with lib;
     let
       cfg = config.proxmoxLXC;
     in
-    {
+    mkIf cfg.enable {
       system.build.tarball = pkgs.callPackage ../../lib/make-system-tarball.nix {
         storeContents = [{
           object = config.system.build.toplevel;
