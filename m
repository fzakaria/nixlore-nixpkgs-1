From: "toinux" <26522723+itzwam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/g810-led: support earlySetup in initrd
Date: Sat, 28 Dec 2024 16:00:22 +0000
Message-ID: <368849.patch.dc56ffef5519@nixpkgs.nixlore.dev>
In-Reply-To: <368849@nixpkgs.nixlore.dev>
References: <368849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368849/commits/dc56ffef551900b5c13b11cc63b4af69dfb92b09
X-GitHub-Login: itzwam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/g810-led.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/hardware/g810-led.nix b/nixos/modules/services/hardware/g810-led.nix
index d8918b64a6f0..730620054dbd 100644
--- a/nixos/modules/services/hardware/g810-led.nix
+++ b/nixos/modules/services/hardware/g810-led.nix
@@ -11,6 +11,7 @@ in
   options = {
     services.g810-led = {
       enable = lib.mkEnableOption "g810-led, a Linux LED controller for some Logitech G Keyboards";
+      earlySetup = lib.mkEnableOption "g810-led in early stage initrd";
 
       package = lib.mkPackageOption pkgs "g810-led" { };
 
@@ -38,6 +39,15 @@ in
   config = lib.mkIf cfg.enable {
     environment.etc."g810-led/profile".text = lib.mkIf (cfg.profile != null) cfg.profile;
 
+    boot.initrd = lib.mkIf (cfg.earlySetup && cfg.profile != null) {
+      services.udev.packages = [ cfg.package ];
+      services.udev.binPackages = [ cfg.package ];
+
+      systemd.contents = {
+        "/etc/g810-led/profile".text = cfg.profile;
+      };
+    };
+
     services.udev.packages = [ cfg.package ];
   };
 
