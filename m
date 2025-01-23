From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] nixos/hyperv-guest: remove the now useless videoMode option
Date: Thu, 23 Jan 2025 11:40:48 +0000
Message-ID: <376083.patch.92a580554023@nixpkgs.nixlore.dev>
In-Reply-To: <376083@nixpkgs.nixlore.dev>
References: <376083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376083/commits/92a580554023141bdb90ef51955e81becf644c3f
X-GitHub-Login: ascyii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b20e6abfaf51eec59a154672344d0184e48840da)
---
 nixos/modules/virtualisation/hyperv-guest.nix | 21 +++++++------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/virtualisation/hyperv-guest.nix b/nixos/modules/virtualisation/hyperv-guest.nix
index af7ef02bdcff..1bdf6ab29d39 100644
--- a/nixos/modules/virtualisation/hyperv-guest.nix
+++ b/nixos/modules/virtualisation/hyperv-guest.nix
@@ -6,22 +6,15 @@ let
   cfg = config.virtualisation.hypervGuest;
 
 in {
+  imports = [
+    (mkRemovedOptionModule [ "virtualisation" "hypervGuest" "videoMode" ]
+      "The video mode can now be configured via standard tools, or in Hyper-V VM settings."
+    )
+  ];
+
   options = {
     virtualisation.hypervGuest = {
       enable = mkEnableOption "Hyper-V Guest Support";
-
-      videoMode = mkOption {
-        type = types.str;
-        default = "1152x864";
-        example = "1024x768";
-        description = ''
-          Resolution at which to initialize the video adapter.
-
-          Supports screen resolution up to Full HD 1920x1080 with 32 bit color
-          on Windows Server 2012, and 1600x1200 with 16 bit color on Windows
-          Server 2008 R2 or earlier.
-        '';
-      };
     };
   };
 
@@ -34,7 +27,7 @@ in {
       initrd.availableKernelModules = [ "hyperv_keyboard" ];
 
       kernelParams = [
-        "video=hyperv_fb:${cfg.videoMode}" "elevator=noop"
+        "elevator=noop"
       ];
     };
 
