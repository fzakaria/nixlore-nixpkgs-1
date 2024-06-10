From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/phpfpm: Change phpOptions to structural options
Date: Mon, 10 Jun 2024 11:35:48 +0000
Message-ID: <318740.rc1633099037@nixpkgs.nixlore.dev>
In-Reply-To: <318740.rc1633013417@nixpkgs.nixlore.dev>
References: <318740@nixpkgs.nixlore.dev> <318740.rc1633013417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318740#discussion_r1633099037
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
> @@ -69,9 +74,16 @@ let
>          };
>  
>          phpOptions = mkOption {
> -          type = types.lines;
> +          type = with types; attrsOf (oneOf [ str int ]);

Perhaps it also needs float?

https://www.php.net/manual/en/opcache.configuration.php#ini.opcache.jit-prof-threshold
