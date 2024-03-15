From: "codingcoffee" <codingcoffee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to successfully run `nixos-install` with `xbootldrMountPoint` option
Date: Fri, 15 Mar 2024 06:05:51 +0000
Message-ID: <296059.c1999001507@nixpkgs.nixlore.dev>
In-Reply-To: <296059@nixpkgs.nixlore.dev>
References: <296059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296059#issuecomment-1999001507
X-GitHub-Login: codingcoffee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Facing a new error
```
installing the boot loader...
setting up /etc...
File system "/dev/nvme0n1p2" has wrong type for an EFI System Partition (ESP).
Traceback (most recent call last):
  File "/nix/store/f9pwpw6nl9gi1rqzf6lalkn855slgs10-systemd-boot/bin/systemd-boot-builder", line 394, in <module>
    main()
  File "/nix/store/f9pwpw6nl9gi1rqzf6lalkn855slgs10-systemd-boot/bin/systemd-boot-builder", line 377, in main
    install_bootloader(args)
  File "/nix/store/f9pwpw6nl9gi1rqzf6lalkn855slgs10-systemd-boot/bin/systemd-boot-builder", line 292, in install_bootloader
    subprocess.check_call([f"{SYSTEMD}/bin/bootctl", f"--esp-path={EFI_SYS_MOUNT_POINT}"] + bootctl_flags + ["install"])
  File "/nix/store/3v2ch16fkl50i85n05h5ckss8pxx6836-python3-3.11.8/lib/python3.11/subprocess.py", line 413, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['/nix/store/klc3y2c97sc22wsv1cjwf4dfwcws095l-systemd-255.2/bin/bootctl', '--esp-path=/boot', '--boot-path=/boot/efi', 'install']' returned non-zero exit status 1.
setting up /etc...
setting up /etc...
setting root password...
New password:
Retype new password:
passwd: password updated successfully
installation finished!
```
`/dev/nvme0n1p2` is mounted on `/boot`
`/dev/nvme0n1p1` is mounted on `/boot/efi`
