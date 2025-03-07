From: "shotor" <shotor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxc: Failed to create cgroup
Date: Fri, 07 Mar 2025 03:54:05 +0000
Message-ID: <387705.c2705468860@nixpkgs.nixlore.dev>
In-Reply-To: <387705@nixpkgs.nixlore.dev>
References: <387705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387705#issuecomment-2705468860
X-GitHub-Login: shotor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, I've used with zfs, btrfs and dir storage.
> 
> > Failed to mount "/sys/fs/cgroup"
> 
> Why don't you have cgroups? Are you using a custom kernel?

Nope, I don't even know how to do that. I'm using the 24.11 stable channel with the default kernel.

And I don't know how cgroups works but I see the files:

```sh
 /usr/bin/ls /sys/fs/cgroup
cgroup.controllers      cgroup.procs            cpu.pressure           cpu.stat.local       io.cost.model  io.stat        memory.numa_stat  misc.capacity                  sys-kernel-config.mount
cgroup.max.depth        cgroup.stat             cpuset.cpus.effective  dev-hugepages.mount  io.cost.qos    irq.pressure   memory.pressure   misc.current                   sys-kernel-debug.mount
cgroup.max.descendants  cgroup.subtree_control  cpuset.mems.effective  dev-mqueue.mount     io.pressure    lxc.pivot      memory.reclaim    net_cls                        system.slice
cgroup.pressure         cgroup.threads          cpu.stat               init.scope           io.prio.class  machine.slice  memory.stat       sys-fs-fuse-connections.mount  user.slice
```

Also I'm using podman and qemu/libvirtd fine which also use cgroups as far as I know. Maybe having all 3 (podman, incus, qemu/libvirtd) installed conflicts?

Thanks for looking into this, I can share my config if you want.

Kernel related things I have:

```
 # hardware-configuration.nix - autodetected
  boot.initrd.availableKernelModules = [
    "nvme"
    "xhci_pci"
    "ahci"
    "usbhid"
    "usb_storage"
    "sd_mod"
  ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ "kvm-amd" ];
  boot.extraModulePackages = [ ];

  # boot.nix - custom
  hardware.graphics.enable = true;
  hardware.nvidia = {
    open = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
    nvidiaSettings = true;
    modesetting.enable = true;
    powerManagement.enable = false;
    powerManagement.finegrained = false;
  };
  hardware.nvidia-container-toolkit.enable = true;
  swapDevices = [ { device = "/swapfile"; } ];
  boot.blacklistedKernelModules = [
    "nouveau"
  ];
  boot.kernelModules = [
    "kvm_amd"
    "nvidia"
  ];
  boot.kernelParams = [
    "quiet"
    "splash"
    "boot.shell_on_fail"
    "loglevel=3"
    "rd.systemd.show_status=false"
    "rd.udev.log_level=3"
    "udev.log_priority=3"
    "nvidia-drm.modeset=1"
    "nvidia-drm.fbdev=1"
    "video=5120x1440@60"
  ];
  boot.consoleLogLevel = 0;
  boot.initrd.verbose = false;
  boot.initrd.systemd.enable = true;
  boot.initrd.kernelModules = [ "nvidia" ]
  boot.loader.efi.efiSysMountPoint = "/boot";
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.consoleMode = "max";
  boot.loader.timeout = 0;
  boot.plymouth.enable = true;
  boot.plymouth.theme = "owl";
  boot.plymouth.themePackages = with pkgs; [
    adi1090x-plymouth-themes
  ];
```
