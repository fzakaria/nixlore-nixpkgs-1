From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus : Added openvswitch integration to incus service
Date: Tue, 12 Mar 2024 16:57:16 +0000
Message-ID: <294754.c1992130733@nixpkgs.nixlore.dev>
In-Reply-To: <294754@nixpkgs.nixlore.dev>
References: <294754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294754#issuecomment-1992130733
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this PR introduced a regression for ZFS on `nixpkgs-unstable`. It currently errors out for me when I try to `nixos-rebuild`:
```
       error: A definition for option `systemd.services.incus.path."[definition 1-entry 1]"' is not of type `package or string'. Definition values:
       - In `/nix/store/xcadl56qxa44l2z40aabfsi1adlgn62y-source/nixos/modules/virtualisation/incus.nix':
           [
             <derivation zfs-user-2.2.3>
             "/nix/store/m2wcww4zhbkymywbihxgnp40adkmfm06-zfs-user-2.2.3/lib/udev"
           ]» «derivation /nix/store/bnkny1qgs16q84kshlmfqdnc8a154nzy-coreutils-9.4.drv» «derivation /nix/store/jyqax0n0rm57rbhzsf1gqpsql9vxj9iy-findutils-4.9.0.drv» «derivation /nix/store/vyycb6fbh9nj98isck0k3aaxk7an9fzp-gnugrep-3.11.drv» «derivation /nix/store/fqkyzfpacj5f85b9nc449m585psmwjfc-gnused-4.9.drv» «derivation /nix/store/i5pgf95s1ppyl626s7f7x0bwdbz96dmx-systemd-255.2.drv» ]
```
Reverting this hunk seems to fix the issue:
```diff
diff --git i/nixos/modules/virtualisation/incus.nix w/nixos/modules/virtualisation/incus.nix
index 74217b2411ac..347cadd6a2e5 100644
--- i/nixos/modules/virtualisation/incus.nix
+++ w/nixos/modules/virtualisation/incus.nix
@@ -177,11 +177,10 @@ in
         "network-online.target"
       ];
 
-      path = lib.optional config.boot.zfs.enabled [
+      path = lib.mkIf config.boot.zfs.enabled [
         config.boot.zfs.package
         "${config.boot.zfs.package}/lib/udev"
-      ]
-        ++ lib.optional config.virtualisation.vswitch.enable config.virtualisation.vswitch.package;
+      ];
 
       environment = lib.mkMerge [ {
         # Override Path to the LXC template configuration directory
```
