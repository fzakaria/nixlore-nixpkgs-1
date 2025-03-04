From: "JustinLex" <JustinLex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: How do I generate iPXE files of a flake?
Date: Tue, 04 Mar 2025 08:58:20 +0000
Message-ID: <284715.c2696699292@nixpkgs.nixlore.dev>
In-Reply-To: <284715@nixpkgs.nixlore.dev>
References: <284715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284715#issuecomment-2696699292
X-GitHub-Login: JustinLex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I have written a small flake that builds a fat initramfs netboot image like the [official nixos netboot release](https://github.com/NixOS/nixpkgs/tree/master/nixos/modules/installer/netboot).
You can supply your own nixos configuration modules to customize the netboot image.

I think this should solve your need, @MrHamel, and it can be built with only `nix build`, making it much lighter than nix-netboot-serve.

I plan to use pixiecore and static-web-server to serve these netboots for my [on-prem server environment](https://codeberg.org/jlh/h5b).
```nix
{
  inputs = {
    nixpkgs.url = "nixpkgs/nixos-24.11";
  };
  outputs = { self, nixpkgs, ... }: {
    packages.x86_64-linux.default =

      # Borrowed from nixos release.nix makeNetboot lambda
      # https://github.com/NixOS/nixpkgs/blob/1718372cfe172c160989fcdba1a03e8cca94f588/nixos/release.nix#L161
      let

      # We use the "nixosSystem" flake function instead of importing <eval-config.nix> ourselves like in the <release.nix> "makeNetboot" lambda
      # https://github.com/NixOS/nixpkgs/blob/78c6d58d0f47ce6f2a34bcce1ae9db240fb5d6be/flake.nix#L59
      nixosSystem = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          (nixpkgs + "/nixos/modules/installer/netboot/netboot.nix")  # NixOS Netboot module that builds the netbootRamdisk
          ./configuration.nix
        ];
        specialArgs = {
          # additional arguments to pass to modules
          self = self;
        };
      };

      build = nixosSystem.config.system.build;

      in
      nixosSystem.pkgs.symlinkJoin {
        name = "netboot";
        paths = [
          build.netbootRamdisk
          build.kernel
          build.netbootIpxeScript
        ];
      };
  
  };
}
```
```
$ nix build . --impure
$ ls -Ll result
total 1193524
-r--r--r-- 2 root root  11239936  1 jan  1970 bzImage
-r--r--r-- 1 root root 602051456  1 jan  1970 initrd
-r--r--r-- 1 root root 602051456  1 jan  1970 initrd.zst
dr-xr-xr-x 3 root root        21  1 jan  1970 lib
-r--r--r-- 1 root root       335  1 jan  1970 netboot.ipxe
-r--r--r-- 2 root root   6808857  1 jan  1970 System.map
```
