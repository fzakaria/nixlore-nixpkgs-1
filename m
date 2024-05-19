From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/garage: support 0.9.0+ data_dir format
Date: Sun, 19 May 2024 13:44:16 +0000
Message-ID: <312771.rc1606035712@nixpkgs.nixlore.dev>
In-Reply-To: <312771.rc1606028461@nixpkgs.nixlore.dev>
References: <312771@nixpkgs.nixlore.dev> <312771.rc1606028461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312771#discussion_r1606035712
X-GitHub-Login: flokli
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

The directory in which Garage will store the data blocks of objects. This folder can be placed on an HDD.
Since v0.9.0, Garage supports multiple data directories, refer to https://garagehq.deuxfleurs.fr/documentation/reference-manual/configuration/#data_dir for the exact format.
