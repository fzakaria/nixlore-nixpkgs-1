From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-utils: add perlPackages.FileMimeInfo to xdg-mime-prologue
Date: Thu, 29 Feb 2024 00:18:51 +0000
Message-ID: <291692.rc1506829660@nixpkgs.nixlore.dev>
In-Reply-To: <291692.rc1506764929@nixpkgs.nixlore.dev>
References: <291692@nixpkgs.nixlore.dev> <291692.rc1506764929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291692#discussion_r1506829660
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
> @@ -120,7 +120,11 @@ let
> [...]
>          "$KTRADER" = true;
>        };
> -      prologue = commonPrologue;
> +      prologue = "${writeText "xdg-mime-prologue" ''
> +        export PERL5LIB=${with perlPackages; makePerlPath [ FileMimeInfo ]}
> +        export PATH=$PATH:${coreutils}/bin:${perlPackages.FileMimeInfo}/bin
> +      ''}";
> +

Applied the suggestion. I've also changed `commonPrologue` to also make use of `lib.makeBinPath`.
