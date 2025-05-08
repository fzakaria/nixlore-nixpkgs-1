From: "elsirion" <elsirion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedimint: 0.5.1 -> 0.7.1
Date: Thu, 08 May 2025 08:50:11 +0000
Message-ID: <397967.rc2079211036@nixpkgs.nixlore.dev>
In-Reply-To: <397967.patch.c0f52c28cd35@nixpkgs.nixlore.dev>
References: <397967@nixpkgs.nixlore.dev> <397967.patch.c0f52c28cd35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397967#discussion_r2079211036
X-GitHub-Login: elsirion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fedimintd.nix b/nixos/modules/services/networking/fedimintd.nix
> @@ -49,49 +49,83 @@ let
> [...]
> +          };
> +        };
> +        ui = {
> +          openFirewall = mkOption {
> +            type = types.bool;
> +            default = false;
> +            description = "Opens TCP port in firewall for built-in UI";
> +          };

I wonder if that's a useful option given that the proper way to expose  the UI is via the `nginx` option and not by directly opening the port to an unencrypted web service.
