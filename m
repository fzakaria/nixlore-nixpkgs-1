From: "axelsimon" <axelsimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/system/boot/luksroot.nix: cryptsetup-askpass never exits
Date: Thu, 25 Sep 2025 19:25:15 +0000
Message-ID: <413165.c3335631310@nixpkgs.nixlore.dev>
In-Reply-To: <413165@nixpkgs.nixlore.dev>
References: <413165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413165#issuecomment-3335631310
X-GitHub-Login: axelsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hitting this too. Entering the passphrase at the prompt or piping it to `/crypt-ramfs/passphrase` both fail.

Entering it (pasting it) at the prompt just lands back on the same prompt after claiming "success":
> $ ssh rpi4
> Passphrase for /dev/disk/by-partlabel/disk-root--drive-luks:
Waiting 10 seconds for LUKS to request a passphrase.... - success
Passphrase for /dev/disk/by-partlabel/disk-root-drive-luks:
Waiting 10 seconds for LUKS to request a passphrase.... - success

Piping it to `/crypt-ramfs/passphrase` claims success and exits, but the boot process is actually stuck and i can log right back in to the initramfs over SSH:
> $ ssh rpi4  'cat > /crypt-ramfs/passphrase' < /tmp/boot.key
> Passphrase for /dev/disk/by-partlabel/disk-root-drive-luks:
Waiting 10 seconds for LUKS to request a passphrase.... - success
Passphrase for /dev/disk/by-partlabel/disk-root-drive-luks:
End of file reached. Exiting shell.

> $ ssh rpi4
> Passphrase for /dev/disk/by-partlabel/disk-root--drive-luks:

Interestingly, `cryptsetup-askpass` returns this misleading success message for anything entered. So it looks like nothing is actually being checked.

Any ideas?
