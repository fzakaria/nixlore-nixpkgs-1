From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: init at 0-unstable-2025-05-16
Date: Fri, 16 May 2025 19:26:42 +0000
Message-ID: <404027.rc2093573892@nixpkgs.nixlore.dev>
In-Reply-To: <404027.patch.c4381dafbc17@nixpkgs.nixlore.dev>
References: <404027@nixpkgs.nixlore.dev> <404027.patch.c4381dafbc17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404027#discussion_r2093573892
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
> @@ -0,0 +1,122 @@
> [...]
> +let
> +  pgWithExtensions = postgresql.withPackages (ps: [ ps.plpython3 ]);
> +  pgVersion = postgresql.version;
> +  rev = "00dccfb85c613f9986e0e891432b066cafb60c93";
> +in
> +postgresqlBuildExtension (finalAttrs: {
> +  pname = "omnigres";
> +  version = "${pgVersion}-2025.05.09-${builtins.substring 0 5 rev}";

As mentioned earlier, the versioning policy is described here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning

This should be:

```suggestion
  version = "0-unstable-2025-05-09";
```

(also change the PR title accordingly)
