From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Sat, 05 Jul 2025 10:52:48 +0000
Message-ID: <411958.rc2187094374@nixpkgs.nixlore.dev>
In-Reply-To: <411958.patch.82248a6f7ae1@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev> <411958.patch.82248a6f7ae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#discussion_r2187094374
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -636,6 +637,22 @@ in
> [...]
> +            "a release candidate"
> +          else
> +            null;
> +      in
> +      lib.optional (unstableState != null) ''
> +        PostgreSQL ${lib.versions.major cfg.package.version} is currently ${unstableState},
> +        and is not advised for use in production environments.
> +      ''

While running the VM tests, I noticed that this warning is a bit odd, because it breaks to a newline very quickly without need.

```suggestion
      lib.optional (unstableState != null) "PostgreSQL ${lib.versions.major cfg.package.version} is currently ${unstableState}, and is not advised for use in production environments."
```
