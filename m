From: "CoelacanthusHex" <CoelacanthusHex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrony: Add support for individual options per server + nixfmt
Date: Tue, 27 Aug 2024 18:17:08 +0000
Message-ID: <299763.rc1733327849@nixpkgs.nixlore.dev>
In-Reply-To: <299763.patch.7792ad992de5@nixpkgs.nixlore.dev>
References: <299763@nixpkgs.nixlore.dev> <299763.patch.7792ad992de5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299763#discussion_r1733327849
X-GitHub-Login: CoelacanthusHex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
> @@ -55,14 +58,16 @@ in
> [...]
> +
> +          Can add options by appending them at the end of the string
>          '';
>        };
>  
>        serverOption = mkOption {
>          default = "iburst";
>          type = types.enum [ "iburst" "offline" ];

`serverOption` should be a list of strings since Chrony has 32 options for the `server` plus another one for the `pool`. enum is unsuitable for this option because some `serverOption` have arguments such as `minpoll $interval` and a server directive can have multiple serverOption.
