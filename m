From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11: add efa-nv-peermem
Date: Sun, 01 Dec 2024 12:58:11 +0000
Message-ID: <360375.rc1864885109@nixpkgs.nixlore.dev>
In-Reply-To: <360375.rc1864240106@nixpkgs.nixlore.dev>
References: <360375@nixpkgs.nixlore.dev> <360375.rc1864240106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360375#discussion_r1864885109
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

> I can take a look at pulling it out

I'd suggest we move it out later (if at all), together with the open driver
