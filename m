From: "Bujiraso" <Bujiraso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Desktop: Display bounds broken & mouse-click completely unusable, userland entirely broken on 23.11
Date: Thu, 29 Feb 2024 20:50:34 +0000
Message-ID: <273549.c1971936808@nixpkgs.nixlore.dev>
In-Reply-To: <273549@nixpkgs.nixlore.dev>
References: <273549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273549#issuecomment-1971936808
X-GitHub-Login: Bujiraso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-opening on request.

There's an extremely small delta that got me a working system. I don't have as razor slim and clean a config as above nor the exact code points, but this is definitely all of the important changes. Just some commenting and formatting differences.

Hopefully it can help you @LennysLounge 

```diff
diff --git a/configuration.nix b/configuration.nix
index 6376928..aade405 100644
--- a/configuration.nix
+++ b/configuration.nix
@@ -11,17 +11,30 @@
     ];
 
   # https://support.system76.com/articles/system76-software/
-  hardware.system76.enableAll = true;
   # Enable system76 kernel modules only
   # c/o https://www.reddit.com/r/NixOS/comments/mpqg1u/system76_and_nixos/
   # hardware.system76.kernel-modules.enable = true;
@@ -53,10 +66,13 @@
         desktopManager.gnome.enable = true;
         displayManager= {
           # Enable automatic login for the user.
-          autoLogin.enable = true;
-          autoLogin.user = "bujiraso";
 
-          gdm.enable = true;
+          gdm = {
+            enable = true;
+            wayland = true;
+          };
         };
 
         # Configure keymap in X11
@@ -98,7 +115,7 @@
       pipewire = {
         enable = true;
         alsa.enable = true;
-        alsa.support32Bit = true;
         pulse.enable = true;
         # If you want to use JACK applications, un-comment this
         #jack.enable = true;
@@ -122,8 +139,9 @@
   # Enable sound with pipewire.
   sound.enable = true;
   hardware.pulseaudio.enable = false;
-  security.rtkit.enable = true;
 
   # Define a user account. Don't forget to set a password with ‘passwd’.
   users.users.bujiraso = {
@@ -135,10 +153,9 @@
     # packages = with pkgs; [ ]; # Managed by home-manager
   };
 
-
   # Workaround for GNOME autologin: https://github.com/NixOS/nixpkgs/issues/103746#issuecomment-945091229
-  systemd.services."getty@tty1".enable = false;
-  systemd.services."autovt@tty1".enable = false;
 
   # Allow unfree packages
   nixpkgs.config.allowUnfree = true;
@@ -150,14 +167,14 @@
     gnome.eog
     exfat
     file
-    gnome.gnome-tweaks
-    gnomeExtensions.battery-health-charging
-    gnomeExtensions.gpu-profile-selector
     gparted
     nerdfonts
     ntfs3g
-    spice-gtk
-    system76-keyboard-configurator
     usbutils
     vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
     virtiofsd
diff --git a/hardware-configuration.nix b/hardware-configuration.nix
index cc5491d..0e1e152 100644
--- a/hardware-configuration.nix
+++ b/hardware-configuration.nix
@@ -8,8 +8,8 @@
     [ (modulesPath + "/installer/scan/not-detected.nix")
     ];
 
-  boot.initrd.availableKernelModules = [ "xhci_pci" "thunderbolt" "nvme" "usb_storage" "sd_mod" ];
-  boot.initrd.kernelModules = [ ];
+  boot.initrd.availableKernelModules = [ "xhci_pci" "thunderbolt" "nvme" "usbhid" ];
+  boot.initrd.kernelModules = [ "dm-snapshot" ];
   boot.kernelModules = [ "kvm-intel" ];
   boot.extraModulePackages = [ ];
```
