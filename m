From: "Julio Gutierrez" <413330+bubuntux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add ivsc-firmware to ipu6 option
Date: Fri, 15 Mar 2024 14:30:48 +0000
Message-ID: <296164.patch.811872a489f6@nixpkgs.nixlore.dev>
In-Reply-To: <296164@nixpkgs.nixlore.dev>
References: <296164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296164/commits/811872a489f6ca41809f16a6032658894edf53c2
X-GitHub-Login: bubuntux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/webcam/ipu6.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/video/webcam/ipu6.nix b/nixos/modules/hardware/video/webcam/ipu6.nix
index c2dbdc217bd6..a7767e446bd4 100644
--- a/nixos/modules/hardware/video/webcam/ipu6.nix
+++ b/nixos/modules/hardware/video/webcam/ipu6.nix
@@ -30,7 +30,10 @@ in
       ipu6-drivers
     ];
 
-    hardware.firmware = [ pkgs.ipu6-camera-bins ];
+    hardware.firmware = with pkgs; [
+      ipu6-camera-bins
+      ivsc-firmware
+    ];
 
     services.udev.extraRules = ''
       SUBSYSTEM=="intel-ipu6-psys", MODE="0660", GROUP="video"
