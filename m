From: "ferres" <justferres@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/frigate: add option to configure ffmpeg for more presets
Date: Fri, 16 May 2025 22:37:00 +0000
Message-ID: <407750.patch.c806cd373b34@nixpkgs.nixlore.dev>
In-Reply-To: <407750@nixpkgs.nixlore.dev>
References: <407750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407750/commits/c806cd373b34b2b85b9eba74c9c2400cb8b4441a
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/video/frigate.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 6dc6bab6c036..9dd9c5d1ba91 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -156,6 +156,9 @@ in
     enable = mkEnableOption "Frigate NVR";
 
     package = mkPackageOption pkgs "frigate" { };
+    ffmpegPackage = mkPackageOption pkgs "ffmpeg-headless" {
+      extraDescription = "Custom ffmpeg to optimize HWAccel (https://docs.frigate.video/configuration/hardware_acceleration)";
+    };
 
     hostname = mkOption {
       type = str;
@@ -688,6 +691,7 @@ in
         [
           # unfree:
           # config.boot.kernelPackages.nvidiaPackages.latest.bin
+          cfg.ffmpegPackage
           libva-utils
           procps
           radeontop
