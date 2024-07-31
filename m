From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix nvidia container toolkit docker contamination
Date: Wed, 31 Jul 2024 23:37:55 +0000
Message-ID: <331071.rc1699214253@nixpkgs.nixlore.dev>
In-Reply-To: <331071.rc1698197884@nixpkgs.nixlore.dev>
References: <331071@nixpkgs.nixlore.dev> <331071.rc1698197884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331071#discussion_r1699214253
X-GitHub-Login: ereslibre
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

Do we want to provide applications that are exclusively for configuring the host? We can add them on a separate output as we have discussed, but are they really of any use in our case? I would say no, willing to add them when we get some real use case in case that happens.
