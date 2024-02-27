From: "stottm" <stottm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `OVMFFull.fd` [nixos-23.11]
Date: Tue, 27 Feb 2024 22:05:19 +0000
Message-ID: <291898.c1967702067@nixpkgs.nixlore.dev>
In-Reply-To: <291898@nixpkgs.nixlore.dev>
References: <291898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291898#issuecomment-1967702067
X-GitHub-Login: stottm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the same... (edited to improve md formatting)
```
nix build nixpkgs/nixos-23.11#OVMFFull.fd
error: builder for '/nix/store/5rs95532hp54ywdwd8ikjs0w0y1sz5vs-OVMF-202402.drv' failed with exit code 1;
       last 7 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/b5fvhhqy8432ddm7lpy3h3bk6c13rzbw-edk2-unvendored-src
       > source root is edk2-unvendored-src
       > Running phase: patchPhase
       > 'BaseTools' -> '/nix/store/cb5c3sy6r12qv8d2cfp7cji85jw3p7hi-edk2-202402/BaseTools'
       > cp: cannot create regular file 'OvmfPkg/Csm/Csm16/Csm16.bin': No such file or directory
       > /nix/store/0fpawyv7ya4h142g3pd59i2xhl763rs9-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/5rs95532hp54ywdwd8ikjs0w0y1sz5vs-OVMF-202402.drv'.
```
Also when using nixos-rebuild switch
```
error: builder for '/nix/store/5rs95532hp54ywdwd8ikjs0w0y1sz5vs-OVMF-202402.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/nm7gs38nkwxkflkhm0ancj6nxjaj76wx-qemu-ovmf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/46nynk1dh0v74zaiyqr5l5g3y0wwp1fc-unit-script-libvirtd-config-start.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w403xaqg2wvsvylyq5li91j9cgvsk9gk-unit-libvirtd-config.service.drv' failed to build
building '/nix/store/l00sh50mlvnfgpr09bv21490i03f3lgy-unit-script-suid-sgid-wrappers-start.drv'...
error: 1 dependencies of derivation '/nix/store/kihi7q9m9328pivhnls6f4bxxy8ld7ly-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0dzwwni2p3826pxya11jkacad0vk0634-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5jm16zm2642cnd8favyw7pk1r3f28ygk-nixos-system-nixos-23.11.4801.b7ee09cf5614.drv' failed to build
```
I am not using flakes and am on stable 23.11 with only a handful of unstable packages.
```
### Allow unstable packages when prefixed by 'unstable.packageName'
##  eg. unstable.hyprshot
let
  unstable = import <nixos-unstable> { config = { allowUnfree = true; }; };
in

 environment.systemPackages = with pkgs; [
    unstable.gnupg
    unstable.hyprshot
    unstable.swayidle
    unstable.swaylock-effects
];

```
Here's my vm.nix
```
{ config, pkgs, ... }:

{

  # Enable dconf (System Management Tool)
  programs.dconf.enable = true;

  # Add user to libvirtd group (username altered for privacy)
  users.users.myuser.extraGroups = [ "libvirtd" ];

  # Install necessary packages
  environment.systemPackages = with pkgs; [
    virt-manager
    virt-viewer
    spice spice-gtk
    spice-protocol
    win-virtio
    win-spice
  ];

  # Manage the virtualisation services
  virtualisation = {
    libvirtd = {
      enable = true;
      qemu = {
        swtpm.enable = true;
        ovmf.enable = true;
        ovmf.packages = [ pkgs.OVMFFull.fd ]; ## THIS IS PROBLEM ##
      };
    };
    spiceUSBRedirection.enable = true;
  };
  services.spice-vdagentd.enable = true;

}

```
