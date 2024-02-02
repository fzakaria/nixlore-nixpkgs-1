From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Fri, 02 Feb 2024 15:23:37 +0000
Message-ID: <284507.rc1476198477@nixpkgs.nixlore.dev>
In-Reply-To: <284507.rc1472312554@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.rc1472312554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1476198477
X-GitHub-Login: SomeoneSerge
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

Getting rid of everything we can would be great. Just to make sure, note that libnvidia-container is still one of the (optional?) backends for nvidia-container-toolkit, and also that apptainer and singularity-ce are separate projects which may diverge.
