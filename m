From: "cything" <cything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/garage: add user-given path to ReadWritePaths
Date: Wed, 15 Jan 2025 05:48:48 +0000
Message-ID: <373114.rc1915975036@nixpkgs.nixlore.dev>
In-Reply-To: <373114.rc1915795979@nixpkgs.nixlore.dev>
References: <373114@nixpkgs.nixlore.dev> <373114.rc1915795979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373114#discussion_r1915975036
X-GitHub-Login: cything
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

oops I thought `data_dir` would either be a string or a list. should be fixed now.
