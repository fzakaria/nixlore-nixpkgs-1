From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] xen: nuke, move to by-name.
Date: Sun, 29 Sep 2024 23:16:23 +0000
Message-ID: <345192.rc1780200959@nixpkgs.nixlore.dev>
In-Reply-To: <345192.patch.f5e6e7ac2acd@nixpkgs.nixlore.dev>
References: <345192@nixpkgs.nixlore.dev> <345192.patch.f5e6e7ac2acd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345192#discussion_r1780200959
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26550,11 +26550,9 @@ with pkgs;
>      glusterfsSupport = lib.meta.availableOn stdenv.hostPlatform glusterfs && lib.meta.availableOn stdenv.hostPlatform libuuid;
>    });
>  
> -  # See `xenPackages` source for explanations.
>    # Building with `xen` instead of `xen-slim` is possible, but makes no sense.

Actually, it allows for much slimmer system closure if you use fat xen (default for nixos module), as you will no longer have two xen.efi binaries and command line utilities

But I think it is better to just use slim version everywhere by default.
