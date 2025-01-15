From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/garage: add user-given path to ReadWritePaths
Date: Wed, 15 Jan 2025 00:37:39 +0000
Message-ID: <373114.rc1915795979@nixpkgs.nixlore.dev>
In-Reply-To: <373114.patch.97f27249297b@nixpkgs.nixlore.dev>
References: <373114@nixpkgs.nixlore.dev> <373114.patch.97f27249297b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373114#discussion_r1915795979
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/garage.nix b/nixos/modules/services/web-servers/garage.nix
> @@ -125,18 +125,25 @@ in
> [...]
> -        EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
> -      };
> +      serviceConfig =
> +        let
> +          paths = lib.flatten [
> +            cfg.settings.data_dir
> +            cfg.settings.metadata_dir
> +          ];

I think this will break when setting multiple data dirs, as the format for that is that each entry in the `data_dir` list will be an attrset: https://garagehq.deuxfleurs.fr/documentation/reference-manual/configuration/#data_dir
