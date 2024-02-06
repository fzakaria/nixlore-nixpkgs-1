From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ombi: add baseUrl option
Date: Tue, 06 Feb 2024 07:45:41 +0000
Message-ID: <284311.rc1479341079@nixpkgs.nixlore.dev>
In-Reply-To: <284311.patch.883d86fefaa8@nixpkgs.nixlore.dev>
References: <284311@nixpkgs.nixlore.dev> <284311.patch.883d86fefaa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284311#discussion_r1479341079
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ombi.nix b/nixos/modules/services/misc/ombi.nix
> @@ -31,6 +31,12 @@ in {
>          description = lib.mdDoc "Open ports in the firewall for the Ombi web interface.";
>        };
>  
> +      baseUrl = mkOption {
> +        type = types.str;
> +        default = "/";
> +        description = lib.mdDoc "The base URL for the Ombi web interface.";

`lib.mdDoc` is now just an alias and can be safely removed everywhere.
see https://github.com/NixOS/nixpkgs/commit/d36f950d405369abca5144b14a201bc25c4a080a and https://github.com/NixOS/nixpkgs/pull/237557
