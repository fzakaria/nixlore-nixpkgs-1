From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix nvidia container toolkit docker contamination
Date: Wed, 31 Jul 2024 10:34:30 +0000
Message-ID: <331071.rc1698289245@nixpkgs.nixlore.dev>
In-Reply-To: <331071.rc1698197884@nixpkgs.nixlore.dev>
References: <331071@nixpkgs.nixlore.dev> <331071.rc1698197884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331071#discussion_r1698289245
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

Sooo why do we take care to exclude them if upstream decided to put them in the same package?
