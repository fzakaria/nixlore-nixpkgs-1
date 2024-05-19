From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/garage: support 0.9.0+ data_dir format
Date: Sun, 19 May 2024 13:14:46 +0000
Message-ID: <312771.rc1606030442@nixpkgs.nixlore.dev>
In-Reply-To: <312771.rc1606028461@nixpkgs.nixlore.dev>
References: <312771@nixpkgs.nixlore.dev> <312771.rc1606028461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312771#discussion_r1606030442
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/garage.nix b/nixos/modules/services/web-servers/garage.nix
> @@ -49,7 +49,11 @@ in
> [...]
>            data_dir = mkOption {
>              default = "/var/lib/garage/data";
> -            type = types.path;
> +            example = [ {
> +              path = "/var/lib/garage/data";
> +              capacity = "2T";
> +            } ];
> +            type = with types; either path (listOf attrs);

It didn't cover the old syntax neither. Can you suggest wording?
