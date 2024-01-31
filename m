From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Wed, 31 Jan 2024 05:09:16 +0000
Message-ID: <284507.rc1472311203@nixpkgs.nixlore.dev>
In-Reply-To: <284507.patch.8ba61ebb8acb@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.patch.8ba61ebb8acb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1472311203
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -124,19 +145,28 @@ in
> [...]
> +        registries = lib.mapAttrs (n: v: { registries = v; }) cfg.registries;
> +      };
>  
> -    environment.etc."containers/registries.conf".source = toml.generate "registries.conf" {
> -      registries = lib.mapAttrs (n: v: { registries = v; }) cfg.registries;
> -    };
> +      "containers/policy.json".source =
> +        if cfg.policy != { } then pkgs.writeText "policy.json" (builtins.toJSON cfg.policy)

Is `{ }` less surprising as the neutral value than `null`? (`type = nullOr ...`)?
