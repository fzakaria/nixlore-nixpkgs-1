From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Tue, 06 Feb 2024 01:37:38 +0000
Message-ID: <284507.rc1479123639@nixpkgs.nixlore.dev>
In-Reply-To: <284507@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1479123639
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
> @@ -147,7 +152,7 @@ in
>      openssl
>      squashfsTools # Required at build time by SingularityCE
>    ]
> -  ++ lib.optional enableNvidiaContainerCli nvidia-docker
> +  ++ lib.optional (enableNvidiaContainerCli && !supports-cdi) nvidia-docker

`singularity`/`apptainer` only need the `libnvidia-docker`
