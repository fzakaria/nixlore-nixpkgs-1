From: "Tom Boettcher" <tboett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/coolercontrol: Deprecate nvidiaSupport cfg
Date: Sat, 31 May 2025 16:58:54 +0000
Message-ID: <412720.patch.36e131ed2f80@nixpkgs.nixlore.dev>
In-Reply-To: <412720@nixpkgs.nixlore.dev>
References: <412720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412720/commits/36e131ed2f8050f27bb96b3a69974c35c1af9143
X-GitHub-Login: tboettch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/coolercontrol.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/programs/coolercontrol.nix b/nixos/modules/programs/coolercontrol.nix
index a88611856860..694093bf89e0 100644
--- a/nixos/modules/programs/coolercontrol.nix
+++ b/nixos/modules/programs/coolercontrol.nix
@@ -16,10 +16,10 @@ in
 
       nvidiaSupport = lib.mkOption {
         type = lib.types.bool;
-        default = lib.elem "nvidia" config.services.xserver.videoDrivers;
+        default = false;
         defaultText = lib.literalExpression "lib.elem \"nvidia\" config.services.xserver.videoDrivers";
         description = ''
-          Enable support for Nvidia GPUs.
+          **Deprecated**: Nvidia support is now automatically provided by graphics drivers.
         '';
       };
     };
@@ -54,10 +54,12 @@ in
           let
             nvidiaPkg = config.hardware.nvidia.package;
           in
-          [
-            nvidiaPkg # nvidia-smi
-            nvidiaPkg.settings # nvidia-settings
-          ];
+          lib.warn
+            "programs.coolercontrol.nvidiaSupport is deprecated. Nvidia support is now provided automatically."
+            [
+              nvidiaPkg # nvidia-smi
+              nvidiaPkg.settings # nvidia-settings
+            ];
       })
     ]
   );
