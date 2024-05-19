From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netboot: drop syslinux and grub (10% savings for nixos-anywhere images)
Date: Sun, 19 May 2024 12:59:14 +0000
Message-ID: <312863.c2119230011@nixpkgs.nixlore.dev>
In-Reply-To: <312863@nixpkgs.nixlore.dev>
References: <312863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312863#issuecomment-2119230011
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saving for a standard netboot image:
```
 let
   system = (
     import <nixpkgs/nixos/lib/eval-config.nix> {
       system = builtins.currentSystem;
       modules = [
         (
           { modulesPath, ... }:
           {
             imports = [
               (modulesPath + "/installer/netboot/netboot.nix")
               (modulesPath + "/testing/test-instrumentation.nix")
             ];
           }
         )
       ];
     }
   );
 in
 system.pkgs.symlinkJoin {
   name = "ipxeBootDir";
   paths = [
     system.config.system.build.netbootRamdisk
     system.config.system.build.kernel
     system.config.system.build.netbootIpxeScript
   ];
 }
```
290M -> 277M for the "initrd" 13MB or 5% saving
