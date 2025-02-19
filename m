From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/grub: Undefined subroutine rmtree called at install-grub.pl
Date: Wed, 19 Feb 2025 07:02:44 +0000
Message-ID: <383265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383265
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Tried to update my system and got this error:

```console
building the system configuration...
updating GRUB 2 menu...
Undefined subroutine &main::rmtree called at /nix/store/z57lry92hrfwascb8masrz56lna7783z-install-grub.pl line 388.
Failed to install bootloader
warning: error(s) occurred while switching to the new configuration
```



### Steps to reproduce

1. Use the GRUB bootloader
2. Run `nixos-rebuild switch`/`boot`
3. Get Error

### Expected behaviour

Bootloader installed successfully, no error.

### Relevant log output

```console
building the system configuration...
updating GRUB 2 menu...
Undefined subroutine &main::rmtree called at /nix/store/z57lry92hrfwascb8masrz56lna7783z-install-grub.pl line 388.
Failed to install bootloader
warning: error(s) occurred while switching to the new configuration
```

### Additional context

The relevant line in the mentioned script (install-grub.pl) is:

```perl
rmtree("$bootPath/theme") or die "cannot clean up theme folder in $bootPath\n" if -e "$bootPath/theme";
```

The most recent change to install-grub.pl was with PR #374844 

I believe this is the extend of my grub configuration, let me know if there's anything else I should share:
```nix
    boot = {
      loader = {
        efi.canTouchEfiVariables = true;

        grub = {
          useOSProber = false;
          default = "saved";
          enable = true;
          efiSupport = true;
          device = "nodev";
          splashImage = null;
          configurationLimit = 12;
          theme = pkgs.catppuccin-grub.override { flavor = "macchiato"; };
          extraEntries = ''
            menuentry "Windows 10" --class windows --class os --unrestricted {
              savedefault
              insmod part_gpt
              insmod fat
              insmod search_fs_uuid
              insmod chain
              search --fs-uuid --set=root 34E1-E575
              chainloader /efi/Microsoft/Boot/bootmgfw.efi
            }
          '';
        };
      };

      supportedFilesystems = [
        "ntfs"
        "btrfs"
      ];
    };
```


### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.13, NixOS, 25.05 (Warbler), 25.05.20250218.73cf49b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/nullcube/.config/nix/nix.conf:/home/nullcube/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/nullcube/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/nullcube/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/nullcube/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/nullcube/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/9hv877vmkq1ggw42nqxc16apf0nrspl6-lix-2.91.1/share`
 - nixpkgs: `/nix/store/s1fbk6a410xn8vcaj54iqv22agyn0ria-source`


### Notify maintainers

(There doesn't appear to be a meta.maintainers field in the grub module, and the grub2 package has no maintainers, so I'm just tagging some of the authors of recent commits/PR's)

@Mic92 @azuwis @zimbatm @Anomalocaridid 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/383265
