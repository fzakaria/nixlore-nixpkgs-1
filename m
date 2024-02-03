From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Sat, 03 Feb 2024 12:48:07 +0000
Message-ID: <284507.rc1477060994@nixpkgs.nixlore.dev>
In-Reply-To: <284507.rc1472312554@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.rc1472312554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1477060994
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

There is some information at:

- https://github.com/NVIDIA/nvidia-docker/issues/1268#issuecomment-632692949 [1]
- https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/arch-overview.html [2]

As stated in [2]:

> In the past the nvidia-docker2 and nvidia-container-runtime packages were also discussed as part of the NVIDIA container stack. These packages should be considered deprecated as their functionality has been merged with the nvidia-container-toolkit package. The packages may still be available to introduce dependencies on nvidia-container-toolkit and ensure that older workflows continue to function. For more information on these packages, see the documentation archive for version older than v1.12.0

However, this wording relates to the fact that nvidia-container-runtime was an independent project (https://github.com/NVIDIA/nvidia-container-runtime) and that now it's been merged into the nvidia-container-toolkit. My understanding is that it will be completely replaced by CDI, but I have asked at https://github.com/NVIDIA/nvidia-container-toolkit/issues/335, just to have a clear understanding on that.
