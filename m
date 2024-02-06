From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Tue, 06 Feb 2024 10:58:58 +0000
Message-ID: <284507.rc1479585279@nixpkgs.nixlore.dev>
In-Reply-To: <284507.rc1479123639@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.rc1479123639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1479585279
X-GitHub-Login: ereslibre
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

Just added the new condition to keep the same behavior.
