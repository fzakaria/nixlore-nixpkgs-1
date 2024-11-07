From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] nixos/{demo,installer/virtualbox-demo}: drop
Date: Thu, 07 Nov 2024 12:24:10 +0000
Message-ID: <354218.patch.eb56524d0f10@nixpkgs.nixlore.dev>
In-Reply-To: <354218@nixpkgs.nixlore.dev>
References: <354218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354218/commits/eb56524d0f105115822e20ed2caaee3b7cd4cbc6
X-GitHub-Login: yadokani389
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is no longer referenced anywhere and so will inevitably bitrot,
and doesn’t do anything that isn’t simple to achieve with the
module documentation.
---
 nixos/modules/installer/virtualbox-demo.nix | 61 ---------------------
 nixos/modules/profiles/demo.nix             | 21 -------
 2 files changed, 82 deletions(-)
 delete mode 100644 nixos/modules/installer/virtualbox-demo.nix
 delete mode 100644 nixos/modules/profiles/demo.nix

diff --git a/nixos/modules/installer/virtualbox-demo.nix b/nixos/modules/installer/virtualbox-demo.nix
deleted file mode 100644
index 289a8cf9e506..000000000000
--- a/nixos/modules/installer/virtualbox-demo.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{ lib, ... }:
-
-with lib;
-
-{
-  imports =
-    [ ../virtualisation/virtualbox-image.nix
-      ../installer/cd-dvd/channel.nix
-      ../profiles/demo.nix
-      ../profiles/clone-config.nix
-    ];
-
-  # FIXME: UUID detection is currently broken
-  boot.loader.grub.fsIdentifier = "provided";
-
-  # Allow mounting of shared folders.
-  users.users.demo.extraGroups = [ "vboxsf" ];
-
-  # Add some more video drivers to give X11 a shot at working in
-  # VMware and QEMU.
-  services.xserver.videoDrivers = mkOverride 40 [ "virtualbox" "vmware" "cirrus" "vesa" "modesetting" ];
-
-  powerManagement.enable = false;
-  system.stateVersion = lib.mkDefault lib.trivial.release;
-
-  installer.cloneConfigExtra = ''
-  # Let demo build as a trusted user.
-  # nix.settings.trusted-users = [ "demo" ];
-
-  # Mount a VirtualBox shared folder.
-  # This is configurable in the VirtualBox menu at
-  # Machine / Settings / Shared Folders.
-  # fileSystems."/mnt" = {
-  #   fsType = "vboxsf";
-  #   device = "nameofdevicetomount";
-  #   options = [ "rw" ];
-  # };
-
-  # By default, the NixOS VirtualBox demo image includes SDDM and Plasma.
-  # If you prefer another desktop manager or display manager, you may want
-  # to disable the default.
-  # services.xserver.desktopManager.plasma5.enable = lib.mkForce false;
-  # services.displayManager.sddm.enable = lib.mkForce false;
-
-  # Enable GDM/GNOME by uncommenting above two lines and two lines below.
-  # services.xserver.displayManager.gdm.enable = true;
-  # services.xserver.desktopManager.gnome.enable = true;
-
-  # Set your time zone.
-  # time.timeZone = "Europe/Amsterdam";
-
-  # List packages installed in system profile. To search, run:
-  # \$ nix search wget
-  # environment.systemPackages = with pkgs; [
-  #   wget vim
-  # ];
-
-  # Enable the OpenSSH daemon.
-  # services.openssh.enable = true;
-  '';
-}
diff --git a/nixos/modules/profiles/demo.nix b/nixos/modules/profiles/demo.nix
deleted file mode 100644
index 52ba40902e87..000000000000
--- a/nixos/modules/profiles/demo.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ ... }:
-
-{
-  imports = [ ./graphical.nix ];
-
-  users.users.demo =
-    { isNormalUser = true;
-      description = "Demo user account";
-      extraGroups = [ "wheel" ];
-      password = "demo";
-      uid = 1000;
-    };
-
-  services.displayManager = {
-    autoLogin = {
-      enable = true;
-      user = "demo";
-    };
-    sddm.autoLogin.relogin = true;
-  };
-}
