From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Sun, 21 Sep 2025 08:30:09 +0000
Message-ID: <416148.rc2366097604@nixpkgs.nixlore.dev>
In-Reply-To: <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2366097604
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,536 @@
> [...]
> +        type = nullOrOpt lib.types.path;
> +        default = null;
> +        description = ''
> +          Path to a file containing sensitive environment variables for Traefik. See https://docs.fossorial.io/Pangolin/Configuration/config for more information.
> +          These will overwrite anything defined in the config.
> +        '';
> +        example = "/etc/nixos/secrets/traefik.env";
> +      };

Remove this option. Users should use `services.traefik.environmentFiles` manually.
