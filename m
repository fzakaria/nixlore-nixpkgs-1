From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/udev: allow /bin/sh in udev rules
Date: Thu, 14 Dec 2023 19:42:52 +0000
Message-ID: <274264.c1856474175@nixpkgs.nixlore.dev>
In-Reply-To: <274264@nixpkgs.nixlore.dev>
References: <274264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274264#issuecomment-1856474175
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> First commit says:
> 
> > Using `/bin/sh` in udev rules is fine (as it's guaranteed to point to a
> > (bash) shell on NixOS), and actually is better than hardcoding absolute
> > paths, at least in cases where these rules are also added to the
> > (systemd-based) initrd (via boot.initrd.services.udev.rules).
> 
> Can you explain why `${bash}/bin/sh` is problematic for systemd-based initrd? (EDIT: mixed up ${bash}/bin/sh vs /bin/sh.)

systemd-in-initrd doesn't copy entire store paths, but only binaries. I'm not sure if this is documented in greater detail somewhere, but it's visible in the options (and how they're set) in `nixos/modules/system/boot/systemd/initrd.nix`.
