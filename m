From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Yubikey not recognised by gpg
Date: Mon, 21 Oct 2024 15:06:41 +0000
Message-ID: <349249.c2426957426@nixpkgs.nixlore.dev>
In-Reply-To: <349249@nixpkgs.nixlore.dev>
References: <349249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349249#issuecomment-2426957426
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@YaroKasear pcscd in NixOS, when run properly, doesn't use the PC/SC drivers in `/var/lib/pcsc/drivers`, instead the NixOS module specified a Nix store path for pcscd to discover drivers:

https://github.com/NixOS/nixpkgs/blob/4a5e52829b6af98db554581170524095844daa35/nixos/modules/services/hardware/pcscd.nix#L61

This path can be found at the file `/etc/systemd/system/pcscd.service.d/overrides.conf` in NixOS (in environment `PCSCLITE_HP_DROPDIR`). In my case however that path is empty. Normally it should contain CCID driver for pcscd. That issue is #350129

The reason that `disable-ccid` would be removed is that, per [the manual](https://man.archlinux.org/man/scdaemon.1#disable), `disable-ccid` would ask GnuPG to use PC/SC driver, instead of builtin CCID driver. Due to the above issue that CCID drivers for pcscd is lacking `pkgs.ccid`, it won't work currently.
