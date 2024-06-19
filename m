From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Wed, 19 Jun 2024 14:45:05 +0000
Message-ID: <307068.c2178890180@nixpkgs.nixlore.dev>
In-Reply-To: <307068@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#issuecomment-2178890180
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into another issue:

Not sure if this a new regression or some weird edge-case I'm running into
```
warning: Git tree '/mnt/Projects/personal/nixos-stuff' is dirty
updating systemd-boot from 255.6 to 256
Copied "/nix/store/9j7qf00y1936vwynxgq37r7zh2b01w6v-systemd-256/lib/systemd/boot/efi/systemd-bootaa64.efi" to "/boot/EFI/systemd/systemd-bootaa64.efi".
Copied "/nix/store/9j7qf00y1936vwynxgq37r7zh2b01w6v-systemd-256/lib/systemd/boot/efi/systemd-bootaa64.efi" to "/boot/EFI/BOOT/BOOTAA64.EFI".
Skipping "/boot/EFI/BOOT/BOOTAA64.EFI", same boot loader version in place already.
Traceback (most recent call last):
  File "/nix/store/kma88rn7vwxv3x3lc6x8fqygz1xnm8pq-p17ampilnd20xlbq991qxkycf8gfqgbv-systemd-boot", line 393, in <module>
    main()
  File "/nix/store/kma88rn7vwxv3x3lc6x8fqygz1xnm8pq-p17ampilnd20xlbq991qxkycf8gfqgbv-systemd-boot", line 376, in main
    install_bootloader(args)
  File "/nix/store/kma88rn7vwxv3x3lc6x8fqygz1xnm8pq-p17ampilnd20xlbq991qxkycf8gfqgbv-systemd-boot", line 314, in install_bootloader
    subprocess.check_call([f"{SYSTEMD}/bin/bootctl", f"--esp-path={EFI_SYS_MOUNT_POINT}"] + bootctl_flags + ["update"])
  File "/nix/store/q3x28mimkawkdjlvd78jxv3s0fk25vz8-python3-3.11.9/lib/python3.11/subprocess.py", line 413, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['/nix/store/9j7qf00y1936vwynxgq37r7zh2b01w6v-systemd-256/bin/bootctl', '--esp-path=/boot', 'update']' returned non-zero exit status 1.
```
Edit: is being addressed upstream: https://github.com/systemd/systemd/pull/33400
