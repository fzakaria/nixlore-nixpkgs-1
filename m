From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/glance: add environmentFile option
Date: Tue, 03 Jun 2025 21:32:00 +0000
Message-ID: <413373.rc2124965600@nixpkgs.nixlore.dev>
In-Reply-To: <413373.rc2124937412@nixpkgs.nixlore.dev>
References: <413373@nixpkgs.nixlore.dev> <413373.rc2124937412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413373#discussion_r2124965600
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/glance.nix b/nixos/modules/services/web-apps/glance.nix
> @@ -100,14 +100,64 @@ in
> [...]
> +
> +        Alternatively, you can use a single file with environment variables,
> +        see `services.glance.environmentFile`.
>        '';
>      };
> 
> +    environmentFile = mkOption {
> +      type = types.nullOr types.path;

By this module, no: `environmentFile` is only referenced in the systemd service's `EnvironmentFile`, which passes the path of the file and the systemd service will read it at runtime

However the user can still do stupid things like `environmentFile = pkgs.writeText "glance-environment" "XYZ_API_KEY=xxxx"` which will end up in nix store

I don't think the type has any influence over this, and pretty much all other modules set the same type
