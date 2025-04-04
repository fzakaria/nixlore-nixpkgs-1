From: "n" <twohexed@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nvidia-optimus: blacklist "nvidia_uvm"
Date: Fri, 04 Apr 2025 17:02:06 +0000
Message-ID: <396074.patch.d4aaedc84abf@nixpkgs.nixlore.dev>
In-Reply-To: <396074@nixpkgs.nixlore.dev>
References: <396074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396074/commits/d4aaedc84abfeda948f2597fffc8dd454d6e2593
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even though other NVIDIA modules are blacklisted, `nvidia_uvm` is loaded and the NVIDIA card is still in use; In order to completely disable NVIDIA graphics we need to blacklist the `nvidia_uvm` kernel module
---
 nixos/modules/services/hardware/nvidia-optimus.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/hardware/nvidia-optimus.nix b/nixos/modules/services/hardware/nvidia-optimus.nix
index 7c16cb9676ee..93c9d27668ea 100644
--- a/nixos/modules/services/hardware/nvidia-optimus.nix
+++ b/nixos/modules/services/hardware/nvidia-optimus.nix
@@ -29,6 +29,7 @@ in
       "nvidia"
       "nvidiafb"
       "nvidia-drm"
+      "nvidia_uvm"
       "nvidia-modeset"
     ];
     boot.kernelModules = [ "bbswitch" ];
