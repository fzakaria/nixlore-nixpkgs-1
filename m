From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] nixos/tasks/lvm: assert kernel version for vdo
Date: Sat, 01 Jun 2024 14:21:21 +0000
Message-ID: <316437.patch.bd0539cb2086@nixpkgs.nixlore.dev>
In-Reply-To: <316437@nixpkgs.nixlore.dev>
References: <316437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316437/commits/bd0539cb2086b948cb57cb2e9876efff3e47bfb8
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/lvm.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/tasks/lvm.nix b/nixos/modules/tasks/lvm.nix
index 6748f023ec4c..0b628725969a 100644
--- a/nixos/modules/tasks/lvm.nix
+++ b/nixos/modules/tasks/lvm.nix
@@ -87,6 +87,11 @@ in {
       environment.systemPackages = [ pkgs.thin-provisioning-tools ];
     })
     (mkIf cfg.boot.vdo.enable {
+      assertions = [{
+        assertion = lib.versionAtLeast config.boot.kernelPackages.kernel.version "6.9";
+        message = "boot.vdo.enable requires at least kernel version 6.9";
+      }];
+
       boot = {
         initrd = {
           kernelModules = [ "dm-vdo" ];
