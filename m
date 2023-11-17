From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage1: make append_initrd_secrets script reproducible
Date: Fri, 17 Nov 2023 23:20:44 +0000
Message-ID: <266151.rc1397983875@nixpkgs.nixlore.dev>
In-Reply-To: <266151.rc1386480072@nixpkgs.nixlore.dev>
References: <266151@nixpkgs.nixlore.dev> <266151.rc1386480072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266151#discussion_r1397983875
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -432,7 +432,7 @@ let
>           }
>  
>          # mindepth 1 so that we don't change the mode of /
> -        (cd "$tmp" && find . -mindepth 1 -print0 | sort -z | bsdtar --uid 0 --gid 0 -cnf - -T - | bsdtar --null -cf - --format=newc @-) | \
> +        (cd "$tmp" && find . -mindepth 1 | xargs touch -amt 197001010000 && find . -mindepth 1 -print0 | sort -z | bsdtar --uid 0 --gid 0 -cnf - -T - | bsdtar --null -cf - --format=newc @-) | \

@RaitoBezarius do you want me to change it? I don't have strong feelings about this either.
