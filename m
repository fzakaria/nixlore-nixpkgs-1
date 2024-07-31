From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix nvidia container toolkit docker contamination
Date: Wed, 31 Jul 2024 09:24:14 +0000
Message-ID: <331071.rc1698197884@nixpkgs.nixlore.dev>
In-Reply-To: <331071.patch.f7b4d57421d6@nixpkgs.nixlore.dev>
References: <331071@nixpkgs.nixlore.dev> <331071.patch.f7b4d57421d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331071#discussion_r1698197884
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
> @@ -56,6 +39,12 @@ buildGoModule rec {
>      ./0001-Add-dlopen-discoverer.patch
>    ];
>  
> +  subPackages = [
> +    "cmd/nvidia-ctk"
> +    "cmd/nvidia-container-runtime-hook"
> +    "cmd/nvidia-container-runtime.legacy"
> +  ];

I'm still not convinced why we should filter the targets for the top-level attribute; ofc it's not such a big deal since the user still can `.overrideAttrs (_: { subpackages = [ ... ]; })`, but I don't understand the motivation
