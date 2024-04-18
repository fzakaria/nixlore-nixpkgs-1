From: "Kareem-Medhat" <kareemmny@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/nvidia: add prime.igpuDeviceSection option
Date: Thu, 18 Apr 2024 22:41:39 +0000
Message-ID: <305160.patch.31ced1efffc3@nixpkgs.nixlore.dev>
In-Reply-To: <305160@nixpkgs.nixlore.dev>
References: <305160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305160/commits/31ced1efffc37552742694ed196305204a5ac0ca
X-GitHub-Login: Kareem-Medhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ability to add configuration to iGPU Device Section of Xorg configuration file when using nvidia prime.
---
 nixos/modules/hardware/video/nvidia.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 37d8e53a2e04..2950cb8707e3 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -124,6 +124,17 @@ in {
         '';
       };
 
+      prime.igpuDeviceSection = lib.mkOption {
+        type = lib.types.str;
+        default = "";
+        example = ''
+          Option "PageFlip" "off"
+        '';
+        description = ''
+          Contents of the iGPU Device section of the X server configuration file.
+        '';
+      };
+
       prime.amdgpuBusId = lib.mkOption {
         type = busIDType;
         default = "";
@@ -389,6 +400,9 @@ in {
               ''
               + lib.optionalString (syncCfg.enable && igpuDriver != "amdgpu") ''
                 Option "AccelMethod" "none"
+              ''
+              + ''
+                ${pCfg.igpuDeviceSection}
               '';
           }
           ++ lib.singleton {
