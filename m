From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [24.05] Revert "[24.05] Revert "nixos/steam: add option fontPackages"", backport #315149
Date: Wed, 29 May 2024 17:19:22 +0000
Message-ID: <315674.rc1619235750@nixpkgs.nixlore.dev>
In-Reply-To: <315674.rc1619189345@nixpkgs.nixlore.dev>
References: <315674@nixpkgs.nixlore.dev> <315674.rc1619189345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315674#discussion_r1619235750
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -172,6 +185,8 @@ in {
>        };
>      };
>  
> +    programs.steam.extraPackages = cfg.fontPackages;

> Why do you think so?

Previously, `extraPackages` defaulted to `[ ]`.

https://github.com/NixOS/nixpkgs/blob/daa52e1d9e89a4df5b844d26225db10fc9475739/nixos/modules/programs/steam.nix#L75-L77

And now you have `programs.steam.extraPackages = cfg.fontPackages;` in addition. It's not breaking if `fontPackages` also defaults to `[ ]`, but it effectively has the value of `config.fonts.packages` instead. So, 

> It should fix the CJK font display on Steam and introduce no other side effects.

This will not fix the display if no CJK font is installed system-wide. But in addition, there is the side effect of having all fonts passed via `extraPkgs` to `steamPackages.steam-fhsenv` on every installation with Steam enabled.
