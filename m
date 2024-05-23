From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] multipath-tools: 0.9.6 -> 0.9.8; backport build fix for musl libc 1.2.5
Date: Thu, 23 May 2024 09:06:45 +0000
Message-ID: <313682.rc1611312014@nixpkgs.nixlore.dev>
In-Reply-To: <313682.rc1610751217@nixpkgs.nixlore.dev>
References: <313682@nixpkgs.nixlore.dev> <313682.rc1610751217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313682#discussion_r1611312014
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

Fair! done
