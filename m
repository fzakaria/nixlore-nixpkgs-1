From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgres-lsp: 0-unstable-2024-03-24 -> 0.5.0
Date: Sat, 19 Apr 2025 14:13:49 +0000
Message-ID: <395576.rc2051491461@nixpkgs.nixlore.dev>
In-Reply-To: <395576.r2779977409@nixpkgs.nixlore.dev>
References: <395576@nixpkgs.nixlore.dev> <395576.r2779977409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395576#discussion_r2051491461
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postgrestools/package.nix b/pkgs/by-name/po/postgrestools/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "supabase";
> +    repo = "postgres_lsp";
> +    tag = finalAttrs.version;
> +    hash = "sha256-JRCuqJvC+OBdYe2JORwOfghr7smVLsROwrhk5H+SSkc=";
> +    fetchSubmodules = true;
> +  };

So.. the package was named `postgres_lsp` upstream and `postgres-lsp` before. It was hosted at `supabase/postgres_lsp`.

It is now named `@postgrestools/postgrestools` on NPM and is hosted at `supabase-community/postgres-language-server`. The website is `pgtools.dev`, the headline on there says "Postgres Tools", while `<title>` says "Postgres Language Server". The VSCode extension is called "PostgresTools" (without space this time).

I suggest upstream figures out their naming first, before we change it.

Once we **do** change the name, we should probably add an alias for the old name (although I don't know how long this has been packaged by now).
