From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] multipath-tools: 0.9.6 -> 0.9.8; backport build fix for musl libc 1.2.5
Date: Thu, 23 May 2024 07:37:26 +0000
Message-ID: <313682.rc1611159715@nixpkgs.nixlore.dev>
In-Reply-To: <313682.rc1610751217@nixpkgs.nixlore.dev>
References: <313682@nixpkgs.nixlore.dev> <313682.rc1610751217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313682#discussion_r1611159715
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/multipath-tools/default.nix b/pkgs/os-specific/linux/multipath-tools/default.nix
> @@ -21,20 +22,29 @@
> [...]
> +
>    postPatch = ''
>      substituteInPlace create-config.mk \
>        --replace /bin/echo ${coreutils}/bin/echo
>  
> -    substituteInPlace multipathd/multipathd.service \
> +    substituteInPlace multipathd/multipathd.service.in \
>        --replace /sbin/multipathd "$out/bin/multipathd"

replace-warn matches better the previous usage and if we would have changed that, we could have expressed hundreds of none matching lines which then would have been breakages
