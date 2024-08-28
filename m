From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {prisma,prisma-engines}: 5.16.1 -> 5.18.0
Date: Wed, 28 Aug 2024 09:04:30 +0000
Message-ID: <337521.rc1734292451@nixpkgs.nixlore.dev>
In-Reply-To: <337521.patch.dcbcaee4cf05@nixpkgs.nixlore.dev>
References: <337521@nixpkgs.nixlore.dev> <337521.patch.dcbcaee4cf05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337521#discussion_r1734292451
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prisma/package.nix b/pkgs/by-name/pr/prisma/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    done
> +
> +    makeWrapper "${lib.getExe nodejs}" "$out/bin/prisma" \
> +      --add-flags "$out/lib/node_modules/prisma/packages/cli/build/index.js" \
> +      --set PRISMA_SCHEMA_ENGINE_BINARY ${prisma-engines}/bin/schema-engine \
> +      --set PRISMA_QUERY_ENGINE_BINARY ${prisma-engines}/bin/query-engine \
> +      --set PRISMA_QUERY_ENGINE_LIBRARY ${lib.getLib prisma-engines}/lib/libquery_engine.node \
> +      --set PRISMA_FMT_BINARY ${prisma-engines}/bin/prisma-fmt

```suggestion
      --set PRISMA_QUERY_ENGINE_LIBRARY ${lib.getLib prisma-engines}/lib/libquery_engine.node
```

`PRISMA_FMT_BINARY` doesn't exist anymore since quite a while, it has been replaced with a WASM module around two years ago. I'm not sure why `prisma-fmt` binary even still exists, maybe because of some third-party clients, Prisma itself is not using it in any way.
