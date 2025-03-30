From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] spliit: init at 1.19.1
Date: Sun, 30 Mar 2025 16:41:02 +0000
Message-ID: <394621.rc2020197926@nixpkgs.nixlore.dev>
In-Reply-To: <394621.patch.3a650273c41e@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev> <394621.patch.3a650273c41e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621#discussion_r2020197926
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spliit/package.nix b/pkgs/by-name/sp/spliit/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +        set -eu pipefail
> +
> +        export PRISMA_SCHEMA_ENGINE_BINARY="${prisma-engines}/bin/schema-engine";
> +        export PRISMA_QUERY_ENGINE_BINARY="${prisma-engines}/bin/query-engine";
> +        export PRISMA_QUERY_ENGINE_LIBRARY="${prisma-engines}/lib/libquery_engine.node";
> +        export PRISMA_FMT_BINARY="${prisma-engines}/bin/prisma-fmt";
> +
> +        cd "$(dirname "$0")/.."

 What about using `makeWrapper` with `--set` and `--chdir` (unsure)?
