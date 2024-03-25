From: "poweredbypie" <poweredbypie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild` failed to run in rescue USB `chroot` when `sudo` is not installed (used `doas` instead)
Date: Mon, 25 Mar 2024 01:29:44 +0000
Message-ID: <268134.c2017052218@nixpkgs.nixlore.dev>
In-Reply-To: <268134@nixpkgs.nixlore.dev>
References: <268134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268134#issuecomment-2017052218
X-GitHub-Login: poweredbypie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the same issue but only because my EFI entries got wiped somehow (no data lost, just EFI entry broke). Turns out (in my case) I could just reinstall the bootloader entries as shown in the wiki: https://nixos.wiki/wiki/Bootloader#From_an_installation_media
If this link is broken in the future, here's the command I ran in a Ubuntu installation USB (after manually mounting system root in `/mnt`, along with dev, sys, and proc): 
```sh
NIXOS_INSTALL_BOOTLOADER=1 chroot /mnt /nix/var/nix/profiles/system/bin/switch-to-configuration boot
```
