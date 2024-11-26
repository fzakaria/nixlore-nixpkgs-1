From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/azure: add Gen 2 VM, aarch64 and accelerated networking support
Date: Tue, 26 Nov 2024 00:13:09 +0000
Message-ID: <333508.rc1857498306@nixpkgs.nixlore.dev>
In-Reply-To: <333508.patch.94683f9e55d4@nixpkgs.nixlore.dev>
References: <333508@nixpkgs.nixlore.dev> <333508.patch.94683f9e55d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333508#discussion_r1857498306
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/azure-common.nix b/nixos/modules/virtualisation/azure-common.nix
> @@ -1,67 +1,85 @@
> [...]
> -    ENV{DEVTYPE}=="disk", KERNEL!="sda" SUBSYSTEM=="block", SUBSYSTEMS=="scsi", KERNELS=="?:0:0:13", ATTR{removable}=="0", SYMLINK+="disk/by-lun/13"
> -    ENV{DEVTYPE}=="disk", KERNEL!="sda" SUBSYSTEM=="block", SUBSYSTEMS=="scsi", KERNELS=="?:0:0:14", ATTR{removable}=="0", SYMLINK+="disk/by-lun/14"
> -    ENV{DEVTYPE}=="disk", KERNEL!="sda" SUBSYSTEM=="block", SUBSYSTEMS=="scsi", KERNELS=="?:0:0:15", ATTR{removable}=="0", SYMLINK+="disk/by-lun/15"
> -
> -  '';
> -
> +  imports = [
> +    ../profiles/headless.nix

@codgician You write in the PR description

> Remove reference of `headless` profile to make the console input work (and being able to select boot entries).

But then you'r eadding `profiles/headless.nix` back here, so that conflicts.

Does the current config actually allow you to select GRUB boot menus?

Also, what does `headless.nix` have to do with GRUB entries?

There are no GRUB related options being set here:

https://github.com/codgician/nixpkgs/blob/94683f9e55d47996b7403791863143f7afad8a51/nixos/modules/profiles/headless.nix

The only thing that's disabled is the serial console of _Linux_ -- which is also bad breaks the Azure Serial Console working on NixOS when Linux is booted, but should not affect GRUB menu selection.

Can you elaborate?

Another question:

How does this work at all when `v2` is used, given that  [`boot.loader.grub.efiSupport`](https://search.nixos.org/options?channel=24.05&show=boot.loader.grub.efiSupport&from=0&size=50&sort=relevance&type=packages&query=grub+efi) defaults to `false`?

---

I'm currently fixing it like this, for GRUB on V2 (which is EFI):

```nix
    boot.loader.systemd-boot.enable = false;
    boot.loader.grub = {
      enable = true;
      efiSupport = true;
      # Override needed because nixpkgs's `azure-common.nix` sets `device = "/dev/sda"`,
      # which renders into a mergeable list option that would include that AND `nodev`.
      devices = lib.mkOverride 99 [ "nodev" ];
      efiInstallAsRemovable = true; # see note [hetzner-canTouchEfiVariables] for an explanation
      # Enable Azure Serial Console to work with GRUB.
      # See https://learn.microsoft.com/en-us/troubleshoot/azure/virtual-machines/linux/serial-console-grub-proactive-configuration
      # Note previous serial output may not be cleared by GRUB, making
      # it hard to read the menu until you navigate with the arrow keys.
      extraConfig = ''
        serial --unit=0 --speed=115200 --word=8 --parity=no --stop=1
        terminal_input --append serial
        terminal_output --append serial
      '';
    };
    boot.loader.efi.canTouchEfiVariables = false;
```

Note the `extraConfig` to make the GRUB2 serial output work.

Screenshot of it working in Azure:

![Screenshot from 2024-11-26 00-43-51](https://github.com/user-attachments/assets/3a722ade-d0f6-4359-9091-900ef1e3c591)


And I'm re-enabling the serial output of Linux like this:

```nix
    # Explicitly enable serial-getty on ttyS0, otherwise a login prompt will only
    # be shown on the first serial device (hvc0 in our case).
    # See: http://0pointer.de/blog/projects/serial-console.html (section Serial Terminals)
    systemd.services."serial-getty@ttyS0" = {
      enable = true;
      wantedBy = [ "getty.target" ]; # to start at boot
      serviceConfig.Restart = "always"; # restart when session is closed
    };
  };
```
