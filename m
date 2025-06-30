From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Mon, 30 Jun 2025 15:50:03 +0000
Message-ID: <411958.rc2175403860@nixpkgs.nixlore.dev>
In-Reply-To: <411958.patch.82248a6f7ae1@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev> <411958.patch.82248a6f7ae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#discussion_r2175403860
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -620,6 +620,22 @@ in
> [...]
> +            "in beta"
> +          else if lib.hasInfix "rc" cfg.package.version then
> +            "a release candidate"
> +          else
> +            null;
> +      in
> +      lib.optional (unstableState != null) ''
> +        PostgreSQL ${cfg.package.psqlSchema} is currently ${unstableState},

`psqlSchema` is the same as the major version number... but it doesn't *represent* the version number. It can theoretically be something else. I could override the postgresql package to get a different location for my data dir - and this would show up here.

I'd just use `cfg.package.version` here.
