From: "makoConstruct" <makoConstruct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch stopped working. "could not find any previously installed systemd-boot (but bootctl doesn't return 1)"
Date: Wed, 27 Dec 2023 04:39:32 +0000
Message-ID: <275365.c1869941106@nixpkgs.nixlore.dev>
In-Reply-To: <275365@nixpkgs.nixlore.dev>
References: <275365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275365#issuecomment-1869941106
X-GitHub-Login: makoConstruct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Fix:

I set ~~`boot.loader.efi.efiSysMountPoint = "/boot/efi";`~~ and rebuild is working now!

(edit: This started getting "The option \`boot.loader.efi.efiSystemMountPoint' does not exist." Indeed, the name of the option was changed to `boot.loader.efi.efiSysMountPoint = "boot/efi/";`)

We should still try to figure out whether there's a way we can automate whatever's going on here!

Does anyone else have their boot set to /boot/efi, does nixos install sometimes do that, and if so shouldn't default hardware configs handle that gracefully?
