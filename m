From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/garage: add env-var wrapper for admin cli
Date: Fri, 15 Mar 2024 18:49:34 +0000
Message-ID: <294542.rc1526699793@nixpkgs.nixlore.dev>
In-Reply-To: <294542.rc1518656549@nixpkgs.nixlore.dev>
References: <294542@nixpkgs.nixlore.dev> <294542.rc1518656549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294542#discussion_r1526699793
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/garage.nix b/nixos/modules/services/web-servers/garage.nix
> @@ -75,7 +75,17 @@ in
> [...]
> +        # makes working with the cli quite a bit nicer
> +        pkgs.writeScriptBin "garage" ''
> +          env - $(cat ${cfg.environmentFile}) ${lib.getExe cfg.package} $@
> +        ''
> +        )]
> +      else [
> +        cfg.package
> +      ]; # For administration

I updated the script.
