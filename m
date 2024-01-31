From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Wed, 31 Jan 2024 14:43:34 +0000
Message-ID: <284507.rc1472928887@nixpkgs.nixlore.dev>
In-Reply-To: <284507.rc1472312554@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.rc1472312554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1472928887
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
> @@ -177,9 +173,7 @@ in
>      privileged-un-utils
>      squashfsTools # mksquashfs unsquashfs # Make / unpack squashfs image
>      squashfuse # squashfuse_ll squashfuse # Mount (without unpacking) a squashfs image without privileges
> -  ]
> -  ++ lib.optional enableNvidiaContainerCli nvidia-docker
> -  ;
> +  ];

Unless I'm mistaken I think we can virtually get rid of `libnvidia-container` at some point. Singularity 4.0 supports CDI as well: https://sylabs.io/2023/10/introducing-cdi-support-to-singularityce-4-0/.

Do you know if `libnvidia-container` serves another usage not covered by CDI? I do wonder if there are still use cases depending on it when we introduce CDI.

I think if users want to use GPU's from Kubernetes the story is a bit different, have to check, but eventually everything will be CDI based as far as I know.
