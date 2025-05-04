From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: init at 0-unstable-2025-05-16
Date: Sun, 04 May 2025 21:16:47 +0000
Message-ID: <404027.rc2072716378@nixpkgs.nixlore.dev>
In-Reply-To: <404027.rc2072713779@nixpkgs.nixlore.dev>
References: <404027@nixpkgs.nixlore.dev> <404027.rc2072713779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404027#discussion_r2072716378
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
> @@ -0,0 +1,118 @@
> [...]
> +      # TODO: just some hacky tests, remove this later
> +      extensions
> +    ];
> +
> +  preConfigure = ''
> +    substituteInPlace cmake/PostgreSQLExtension.cmake \
> +      --replace "\''${_ext_dir}" "$out"
> +  '';

The intention there is that this is only necessary if in-tree builds of Postgres are used, which is not the case with Nix.

So ultimately it shouldn't be necessary to do this as long as `install_extensions` or `install_EXT_extension` targets are called, they should install them to wherever pg_config points them to. If it insists on this, it might be something on our end to fix to facilitate.
