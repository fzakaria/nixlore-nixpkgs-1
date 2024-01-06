From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools: disable dynamic linker for static pie
Date: Sat, 06 Jan 2024 11:36:31 +0000
Message-ID: <279046.rc1443726984@nixpkgs.nixlore.dev>
In-Reply-To: <279046.rc1443723629@nixpkgs.nixlore.dev>
References: <279046@nixpkgs.nixlore.dev> <279046.rc1443723629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279046#discussion_r1443726984
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/add-hardening.sh b/pkgs/build-support/bintools-wrapper/add-hardening.sh
> @@ -42,8 +42,13 @@ for flag in "${!hardeningEnableMap[@]}"; do
>              || " ${params[*]} " =~ " -r " \
>              || " ${params[*]} " =~ " -Ur " \
>              || " ${params[*]} " =~ " -i ") ]]; then
> -        if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling LDFlags -pie >&2; fi
> -        hardeningLDFlags+=('-pie')
> +        if (( @isStatic@ )); then
> +          if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling LDFlags -pie --no-dynamic-linker >&2; fi

Then there's no easy way to print the right message.  If I introduce a variable, it's global, so I don't want to do that.
