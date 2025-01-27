From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Mon, 27 Jan 2025 05:16:30 +0000
Message-ID: <376299.rc1929994310@nixpkgs.nixlore.dev>
In-Reply-To: <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r1929994310
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bun/hooks/default.nix b/pkgs/by-name/bu/bun/hooks/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    {
> +      hash ? "",
> +      pname,
> +      workspaces ? [ ],
> +      preInstall ? "",
> +      installFlags ? [ ],
> +      ...
> +    }@args:

```suggestion
  fetchDeps = lib.makeOverridable (
    lib.fetchers.withNormalizedHash { } (
      {
        name ?
          lib.optionalString (args ? "pname" && args ? "version") "${args.pname}-${args.version}-"
          + "bun-deps",
      workspaces ? [ ],
      preInstall ? "",
      installFlags ? [ ],
      outputHash,
      outputHashAlgo,
      ...
    }@args:
```
This introduces a few things:

1) The ability for users to easily override variables in calls of `fetchDeps`, such as `hash`, `src`, `pname`, `version`, etc

2) Proper `name` handling by taking `version` into account, as well as giving us a default fallback in only `bun-deps`

2) Removes the needs for any messing around with different hash types here. `withNormalizedHash` does it all for us, and we only need to take in the direct `mkDerivation` arguments `outputHash` and `outputHashAlgo`
