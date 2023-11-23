From: "Yang, Bo" <bo@preemo.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nvidia: load `nvidia-uvm` kernel module via `softdep` (#267335)
Date: Thu, 23 Nov 2023 18:17:42 +0000
Message-ID: <269473.patch.e02109c9202e@nixpkgs.nixlore.dev>
In-Reply-To: <269473@nixpkgs.nixlore.dev>
References: <269473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269473/commits/e02109c9202e9526b1de1301d4110704637a7898
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 932441c86d7918f1033f651db3637021d87fa3f5)
---
 nixos/modules/hardware/video/nvidia.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index c36775dd24bb..c76883b656d4 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -261,7 +261,16 @@ in {
         ];
         boot = {
           blacklistedKernelModules = ["nouveau" "nvidiafb"];
-          kernelModules = [ "nvidia-uvm" ];
+
+          # Don't add `nvidia-uvm` to `kernelModules`, because we want
+          # `nvidia-uvm` be loaded only after `udev` rules for `nvidia` kernel
+          # module are applied.
+          #
+          # Instead, we use `softdep` to lazily load `nvidia-uvm` kernel module
+          # after `nvidia` kernel module is loaded and `udev` rules are applied.
+          extraModprobeConfig = ''
+            softdep nvidia post: nvidia-uvm
+          '';
         };
         systemd.tmpfiles.rules =
           lib.optional config.virtualisation.docker.enableNvidia
