From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11: add efa-nv-peermem
Date: Sat, 30 Nov 2024 12:31:04 +0000
Message-ID: <360375.rc1864240106@nixpkgs.nixlore.dev>
In-Reply-To: <360375.patch.56f96df23af3@nixpkgs.nixlore.dev>
References: <360375@nixpkgs.nixlore.dev> <360375.patch.56f96df23af3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360375#discussion_r1864240106
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -246,6 +247,12 @@ let
> [...]
>            })
>            openSha256;
> +        efa-nv-peermem = lib.mapNullable
> +          (nvidia-open: callPackage ../efa/nv-peermem.nix {
> +            inherit nvidia-open;
> +            broken = brokenEFANVPeerMem;
> +          })
> +          self.open;

It's a nit and it's certainly OK for the first iteration, but I think making the open driver a passthru attribute of `nvidia_x11` might have been a mistake in the first place, and maybe we're repeating it.

But this is a part of the separate conversation about untangling nvidia drivers from `services.xserver.videoDrivers`
