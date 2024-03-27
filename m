From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libguestfs with appliance by default
Date: Wed, 27 Mar 2024 19:14:41 +0000
Message-ID: <278954.c2023780136@nixpkgs.nixlore.dev>
In-Reply-To: <278954@nixpkgs.nixlore.dev>
References: <278954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278954#issuecomment-2023780136
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Et7f3 I've pushed what I have in the `guestfs-default-appliance-wip` branch of my fork:

https://github.com/minijackson/nixpkgs/tree/guestfs-default-appliance-wip

But it's more complicated than I initially thought. Building the appliance is about building a small image of a given Linux distribution, with some tools installed.

How `supermin` does it is by using the host's package manager to create a small rootfs, and install extra packages in it. The call to the host's package manager needs internet connection, and assumes the host is configured with repos and such.

That doesn't work for us. I think the best we could do would be to create our own small NixOS appliance with the same tools installed, and the same init script.

For more info in the libguestfs source code:

- `m4/guestfs-appliance.m4` search for the `--with-distro` option
- `appliance/Makefile.am` search for:
  - the `HAVE_RPM` conditional
  - the `guestfsd.deps` target
- `appliance/packagelist.in`
- `appliance/make.sh.in` (the script that builds the appliance)
- `appliance/init` (the init script for the appliance)

On another note, I don't think `supermin` can work on NixOS without either upstream support for NixOS, or using something like Distrobox. But both would only work in the Nix sandbox by using a fixed-output derivation and fixed repos (like CentOS/Rocky's *vault* repos), or by using impure derivations.

Thanks for reaching out, I'm quite busy these days, but still open for discussion if you're still interested.
