From: "Brendan Golden" <git_laptop@brendan.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/proxmox-lxc: allow importing module without activation, for used in mixed machine clusters
Date: Thu, 16 Nov 2023 00:07:38 +0000
Message-ID: <267764.patch.c20f3b70abe2@nixpkgs.nixlore.dev>
In-Reply-To: <267764@nixpkgs.nixlore.dev>
References: <267764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267764/commits/c20f3b70abe262daa3eaad9c4a79cb0ddc70e9f2
X-GitHub-Login: Silver-Golden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/proxmox-lxc.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/proxmox-lxc.nix b/nixos/modules/virtualisation/proxmox-lxc.nix
index ff1c0972166c..751e09c43a9e 100644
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
