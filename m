From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmscon: configure keymap from xserver xkb config
Date: Sat, 29 Jun 2024 21:33:33 +0000
Message-ID: <271914.rc1660000836@nixpkgs.nixlore.dev>
In-Reply-To: <271914.patch.6447fae5d020@nixpkgs.nixlore.dev>
References: <271914@nixpkgs.nixlore.dev> <271914.patch.6447fae5d020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271914#discussion_r1660000836
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
> @@ -41,6 +41,14 @@ in {
>            }; in nullOr (nonEmptyListOf fontType);
>        };
>  
> +      useXkbConfig = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = lib.mdDoc ''

I think this `lib.mdDoc` causes CI errors. Could you please try to remove it? Or even better test yourself before pushing.
