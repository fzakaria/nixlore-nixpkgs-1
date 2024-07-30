From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't deploy nixos config due to systemd-boot
Date: Tue, 30 Jul 2024 22:19:14 +0000
Message-ID: <331170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331170
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
> Adding configuration to bootloader
updating systemd-boot from 255.6 to 256.2
Copied "/nix/store/0zmji8sw3jm1j4akllcwc6g7i8cilyza-systemd-256.2/lib/systemd/boot/efi/systemd-bootx64.efi" to "/boot/EFI/systemd/systemd-bootx64.efi".
Copied "/nix/store/0zmji8sw3jm1j4akllcwc6g7i8cilyza-systemd-256.2/lib/systemd/boot/efi/systemd-bootx64.efi" to "/boot/EFI/BOOT/BOOTX64.EFI".
Skipping "/boot/EFI/BOOT/bootx64.efi", same boot loader version in place already.
Traceback (most recent call last):
  File "/nix/store/9hw4mcs252y410cb5nr3l705nvylxh7a-systemd-boot", line 535, in <module>
    main()
  File "/nix/store/9hw4mcs252y410cb5nr3l705nvylxh7a-systemd-boot", line 518, in main
    install_bootloader(args)
  File "/nix/store/9hw4mcs252y410cb5nr3l705nvylxh7a-systemd-boot", line 438, in install_bootloader
    run(
  File "/nix/store/9hw4mcs252y410cb5nr3l705nvylxh7a-systemd-boot", line 156, in run
    return subprocess.run(cmd, check=True, text=True, stdout=stdout)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/l014xp1qxdl6gim3zc0jv3mpxhbp346s-python3-3.12.4/lib/python3.12/subprocess.py", line 571, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command '['/nix/store/0zmji8sw3jm1j4akllcwc6g7i8cilyza-systemd-256.2/bin/bootctl', '--esp-path=/boot', 'update']' returned non-zero exit status 1.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `sudo nixos-rebuild switch`

### Expected behavior
no error

### Screenshots

### Additional context

probably relevant config
```
boot.initrd.systemd.enable = true;
boot.loader.systemd-boot.enable = true;
boot.loader.efi.canTouchEfiVariables = true;
```
Also do use sops-nix with templating, which means I cannot use sysusers or etc-overlay.
Let me know if there's anything else possibly relevant.
### Notify maintainers

@NixOS/systemd (?)

### Metadata

Currently trying to deploy a config based off `nixos-unstable` (52ec9ac3b12395ad677e8b62106f0b98c1f8569d) with some unrelated fixes applied, e.g. (b39541212b233d664d07854d22d29802c6ed7948, 9b45f43dc2d0c29750948c53ac2d84bb822a85bf)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331170
