From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] multipath-tools: 0.9.6 -> 0.9.8; backport build fix for musl libc 1.2.5
Date: Wed, 22 May 2024 22:56:31 +0000
Message-ID: <313682.rc1610766015@nixpkgs.nixlore.dev>
In-Reply-To: <313682.rc1610751217@nixpkgs.nixlore.dev>
References: <313682@nixpkgs.nixlore.dev> <313682.rc1610751217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313682#discussion_r1610766015
X-GitHub-Login: yu-re-ka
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

why is replace-fail not the default?
