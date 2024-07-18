From: "J" <j@openmesh.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] Ensure ISO image can USB, EFI, and BIOS boot. Brand with Xnode/OS on getty
Date: Thu, 18 Jul 2024 06:28:41 +0000
Message-ID: <328103.patch.5d14c9add536@nixpkgs.nixlore.dev>
In-Reply-To: <328103@nixpkgs.nixlore.dev>
References: <328103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328103/commits/5d14c9add53610c9181a9b96ec1b2801fc8ecb1d
X-GitHub-Login: dowdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 packages/iso.nix | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/packages/iso.nix b/packages/iso.nix
index e493409c1213..0eeea991a01f 100644
--- a/packages/iso.nix
+++ b/packages/iso.nix
@@ -2,14 +2,33 @@
 let
   isoModule = { config, lib, pkgs, ... }: {
     config = {
+      documentation = {
+        nixos = {
+          enable = false;
+        };
+        doc = {
+          enable = false;
+        };
+      };
+      services = {
+        getty = {
+          greetingLine = ''<<< Welcome to Openmesh Xnode/OS ${config.system.nixos.label} (\m) - \l >>>'';
+        };
+      };
       boot = {
         loader = {
           timeout = lib.mkForce 1;
           grub = {
-            timeoutStyle = "countdown";
+            timeoutStyle = lib.mkForce "countdown";
           };
         };
       };
+      isoImage = {
+        forceTextMode = true;
+        makeBiosBootable = true;
+        makeEfiBootable = true;
+        makeUsbBootable = true;
+      };
       environment = {
         systemPackages = [
           pkgs.nyancat
