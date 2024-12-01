From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11: add efa-nv-peermem
Date: Sun, 01 Dec 2024 02:24:53 +0000
Message-ID: <360375.rc1864707041@nixpkgs.nixlore.dev>
In-Reply-To: <360375.rc1864240106@nixpkgs.nixlore.dev>
References: <360375@nixpkgs.nixlore.dev> <360375.rc1864240106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360375#discussion_r1864707041
X-GitHub-Login: sielicki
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

Yeah, as I wrote on matrix, I really don't like that this has to be here... but as of today this codesmell is (IMO) a lesser evil than the footgun of having efa-nv-peermem exist in top-level.nix with an abstract nvidia_x11 argument (which would default to nvidiaPackages.stable unless explicitly overridden).

I can take a look at pulling it out, but I don't know what to expect in terms of breakage and rebuilds... I want this module present when boot-testing changes I want to make on libfabric/nccl, and if untangling nvidia-open is messy, I'd rather handle it as a follow-up to avoid blocking progress on the userspace side of things.

On the other hand, adding a new attribute here already causes some mass rebuilds, so maybe it's a horse apiece.
