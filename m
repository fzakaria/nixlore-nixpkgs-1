From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livebook: Use `mix release` to build instead of escript
Date: Wed, 24 Jan 2024 11:52:05 +0000
Message-ID: <283447.rc1464803951@nixpkgs.nixlore.dev>
In-Reply-To: <283447.rc1464792072@nixpkgs.nixlore.dev>
References: <283447@nixpkgs.nixlore.dev> <283447.rc1464792072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283447#discussion_r1464803951
X-GitHub-Login: Munksgaard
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

> shouldn't it be cfg.environmentFile != null ?

Yes! Will fix right away.

> also I've never seen the environment attribute before, will it merge correctly the environmentFile and the environment attribute set ?

It is used in other NixOS service definitions, such as [oci-containers](https://search.nixos.org/options?channel=unstable&show=virtualisation.oci-containers.containers.%3Cname%3E.environment&from=0&size=50&sort=relevance&type=packages&query=virtualisation.oci-containers.containers.%3Cname%3E.environment), but I am happy to give it another name if desired. 

Why both `environment` and `environmentFile`? I think it makes sense to be able to divide up sensitive information, such as `LIVEBOOK_PASSWORD` and put that in `environmentFile` and non-sensitive information, such as `LIVEBOOK_PORT` and put that in `environment`.

The relationship between the two arguments is defined [here](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#EnvironmentFile=). It is my understanding that `EnvironmentFile` supersedes `Environment`.
