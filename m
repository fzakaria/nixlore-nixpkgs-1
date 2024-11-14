From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.sqlite_fdw: init at 2.4.0
Date: Thu, 14 Nov 2024 19:25:23 +0000
Message-ID: <350353.rc1842778689@nixpkgs.nixlore.dev>
In-Reply-To: <350353.patch.0d9b64a98ca5@nixpkgs.nixlore.dev>
References: <350353@nixpkgs.nixlore.dev> <350353.patch.0d9b64a98ca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350353#discussion_r1842778689
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/sqlite_fdw.nix b/pkgs/servers/sql/postgresql/ext/sqlite_fdw.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version = "2.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "pgspider";
> +    repo = "sqlite_fdw";
> +    rev = "v2.4.0";
> +    hash = "sha256-u51rcKUH2nZyZbI2g3crzHt5jiacbTq4xmfP3JgqnnM=";
> +  };

```suggestion
buildPostgresqlExtension rec {
  pname = "sqlite_fdw";
  # TODO: Check whether PostgreSQL 17 is still broken after next update.
  version = "2.4.0";

  src = fetchFromGitHub {
    owner = "pgspider";
    repo = "sqlite_fdw";
    rev = "v${version}";
    hash = "sha256-u51rcKUH2nZyZbI2g3crzHt5jiacbTq4xmfP3JgqnnM=";
  };
```

(or alternatively finalAttrs pattern)

Otherwise it might be easy to forget adjusting one of the versions or forget the broken marker on the next update.
