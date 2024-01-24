From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livebook: Use `mix release` to build instead of escript
Date: Wed, 24 Jan 2024 11:41:31 +0000
Message-ID: <283447.rc1464792072@nixpkgs.nixlore.dev>
In-Reply-To: <283447.patch.1ee8e7283488@nixpkgs.nixlore.dev>
References: <283447@nixpkgs.nixlore.dev> <283447.patch.1ee8e7283488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283447#discussion_r1464792072
X-GitHub-Login: happysalada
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

shouldn't it be cfg.environmentFile != null ?

also I've never seen the environment attribute before, will it merge correctly the environmentFile and the environment attribute set ?
