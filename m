From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix nvidia container toolkit docker contamination
Date: Thu, 01 Aug 2024 00:38:58 +0000
Message-ID: <331071.rc1699246647@nixpkgs.nixlore.dev>
In-Reply-To: <331071.rc1698197884@nixpkgs.nixlore.dev>
References: <331071@nixpkgs.nixlore.dev> <331071.rc1698197884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331071#discussion_r1699246647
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

> We can add them on a separate output as we have discussed, but are they really of any use in our case? I would say no, willing to add them when we get some real use case in case that happens.

Our NixOS module is one thing, the nixpkgs package is another. The packages usually reflect whatever decisions upstream projects make. We deviate to make things more deterministic and unbreak them on nixos, or out of other practical considerations. Aside from that, I've no idea what people might use the package for
