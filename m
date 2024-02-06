From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch --upgrade` behaviour should be consistent when installing the bootloader fails
Date: Tue, 06 Feb 2024 07:06:25 +0000
Message-ID: <286552.c1928902325@nixpkgs.nixlore.dev>
In-Reply-To: <286552@nixpkgs.nixlore.dev>
References: <286552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286552#issuecomment-1928902325
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify, here's what happened.

`BOOTX64.EFI` was owned by another boot loader, i.e. not a systemd-boot binary. This caused `bootctl update` to exit non-zero even though it did update `systemd-bootx64.efi`, which terminated `systemd-boot-builder.py` before it was finished. On subsequent rebuilds, `bootctl update` was not invoked at all because `systemd-bootx64.efi` was found with the up-to-date version, so `systemd-boot-builder.py` was able to finish.

This inconsistency is problematic, but I'm not sure what to do about it.
