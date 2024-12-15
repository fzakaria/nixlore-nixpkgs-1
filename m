From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/etc-overlay: mark `EROFS_FS` kernel configuration option as required
Date: Sun, 15 Dec 2024 22:22:32 +0000
Message-ID: <365450.patch.250359a4d5b5@nixpkgs.nixlore.dev>
In-Reply-To: <365450@nixpkgs.nixlore.dev>
References: <365450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365450/commits/250359a4d5b5afc71fe7fcd007f4999e5b187a3b
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/etc/etc-activation.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/system/etc/etc-activation.nix b/nixos/modules/system/etc/etc-activation.nix
index aed58af780b7..574f19dff0c7 100644
--- a/nixos/modules/system/etc/etc-activation.nix
+++ b/nixos/modules/system/etc/etc-activation.nix
@@ -43,6 +43,10 @@
         "overlay"
       ];
 
+      system.requiredKernelConfig = with config.lib.kernelConfig; [
+        (isEnabled "EROFS_FS")
+      ];
+
       boot.initrd.systemd = {
         mounts = [
           {
