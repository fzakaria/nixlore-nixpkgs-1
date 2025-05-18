From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: init at 0-unstable-2025-05-16
Date: Sun, 18 May 2025 12:55:24 +0000
Message-ID: <404027.rc2094516626@nixpkgs.nixlore.dev>
In-Reply-To: <404027.rc2094104412@nixpkgs.nixlore.dev>
References: <404027@nixpkgs.nixlore.dev> <404027.rc2094104412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404027#discussion_r2094516626
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
> @@ -0,0 +1,130 @@
> [...]
> +    perl
> +    pgWithExtensions
> +    python3
> +    python3Packages.build
> +    readline
> +    sqlite
> +    zlib
> +  ];

Especially interested in what `libcap` is needed for - this is unavailable on darwin and prevents those extensions from building there. Otherwise they seem to build fine.
