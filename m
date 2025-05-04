From: "schonfinkel" <schonfinkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: init at 0-unstable-2025-05-16
Date: Sun, 04 May 2025 22:24:10 +0000
Message-ID: <404027.rc2072728130@nixpkgs.nixlore.dev>
In-Reply-To: <404027.rc2072713779@nixpkgs.nixlore.dev>
References: <404027@nixpkgs.nixlore.dev> <404027.rc2072713779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404027#discussion_r2072728130
X-GitHub-Login: schonfinkel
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

Without this substitution I get into issues during `copy` calls

https://github.com/omnigres/omnigres/blob/master/cmake/PostgreSQLExtension.cmake#L273
