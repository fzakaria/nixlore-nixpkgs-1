From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livebook: Use `mix release` to build instead of escript
Date: Wed, 24 Jan 2024 11:55:34 +0000
Message-ID: <283447.rc1464807801@nixpkgs.nixlore.dev>
In-Reply-To: <283447.rc1464792072@nixpkgs.nixlore.dev>
References: <283447@nixpkgs.nixlore.dev> <283447.rc1464792072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283447#discussion_r1464807801
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/livebook.nix b/nixos/modules/services/development/livebook.nix
> @@ -80,18 +65,11 @@ in
> [...]
> -              inherit (cfg) port;
> -              ip = cfg.address;
> -              name = cfg.erlang_node_name;
> -              sname = cfg.erlang_node_short_name;
> -            } // cfg.options);
> -          in
> -            "${cfg.package}/bin/livebook server ${args}";
> +        EnvironmentFile = optional (cfg.environment != null) cfg.environmentFile;

I'd go further and say we shouldn't have both `environment` and `environmentFile`.

The main reason to use `environmentFile` over `environment` is that you can avoid putting your password in the nix store.  But if you don't care about this, you can easily just generate a file with `pkgs.writeText` like the test does.  So, I'd propose we get rid of `environement` and give an example of using `pkgs.writeText` in the docs.
