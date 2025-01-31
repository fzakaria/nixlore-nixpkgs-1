From: "pegahnikbakht" <pegahnikbakht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Guest VM with SEV-SNP support
Date: Fri, 31 Jan 2025 09:58:22 +0000
Message-ID: <378235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378235
X-GitHub-Login: pegahnikbakht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I have a host with Nixos that has support for SEV-SNP:
```
[root@nixos:~]# dmesg | grep -i sev
[    0.000000] SEV-SNP: RMP table physical range [0x0000000098900000 - 0x00000000a8efffff]
[    4.262831] ccp 0000:46:00.1: sev enabled
[    5.270264] ccp 0000:46:00.1: SEV API:1.55 build:21
[    5.270270] ccp 0000:46:00.1: SEV-SNP API:1.55 build:21
[    5.283039] kvm_amd: SEV enabled (ASIDs 100 - 509)
[    5.283041] kvm_amd: SEV-ES enabled (ASIDs 1 - 99)
[    5.283042] kvm_amd: SEV-SNP enabled (ASIDs 1 - 99)
```
I want to setup a guest vm on that host with SNP support,
I'm using this configuration:
```
{ config, pkgs, ... }:
{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;


  boot.kernelPatches = [{
    name = "kvm-amd-sev";
    patch = null;
    extraConfig = ''
          CRYPTO_DEV_CCP y
          AMD_MEM_ENCRYPT y
          KVM_AMD_SEV y
          SEV_GUEST m
          '';
  }];


  services.xserver.enable = true;

  services.xserver.displayManager.gdm.enable = true;
  programs.sway.enable = true;

  imports = [ <nixpkgs/nixos/modules/virtualisation/qemu-vm.nix> ];
  virtualisation.qemu.options = [
    "-device virtio-vga"
    "-nographic"           # Disable graphical output and use serial console instead
    "-serial" "mon:stdio"  # Attach the serial output to QEMU's monitor
  ];


  users.users.alice = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    initialPassword = "test";
  };

  system.stateVersion = "24.05";

  # VM-specific settings (for headless mode)
  boot.kernelParams = [ "console=ttyS0" "mem_encrypt=on"]; # Enable serial console


  # Optionally, enable SSH for remote login
  services.openssh.enable = true;

  networking.firewall.allowedTCPPorts = [ 22 ];  # Allow SSH port
}
```
and then I use this command to build the vm `nix-build '<nixpkgs/nixos>' -A vm -I nixpkgs=channel:nixos-24.05 -I nixos-config=./configuration.nix`

But then when I ssh into the vm the SNP is not enabled, anything else I should add to the config file?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/378235
