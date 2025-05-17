From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: init at 0-unstable-2025-05-16
Date: Sat, 17 May 2025 11:42:15 +0000
Message-ID: <404027.rc2094102426@nixpkgs.nixlore.dev>
In-Reply-To: <404027.patch.c4381dafbc17@nixpkgs.nixlore.dev>
References: <404027@nixpkgs.nixlore.dev> <404027.patch.c4381dafbc17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404027#discussion_r2094102426
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
> @@ -0,0 +1,130 @@
> [...]
> +    cmake
> +    flex
> +    libtool
> +    pkg-config
> +    perl
> +    python3
> +    python3Packages.build
> +  ];

I can remove `libtool` and `python3Packages.build` without failing the build. Are they really needed?

Also I added `netcat` in nativeBuildInputs, because AFAICT it's used at build-time only, not at run-time.

Lastly, let's add a `strictDeps = true` to make sure that things end up in the correct place, either buildInputs or nativeBuildInputs.

```suggestion
  strictDeps = true;

  nativeBuildInputs = [
    clang_18
    cmake
    flex
    netcat
    pkg-config
    perl
    python3
  ];
```
