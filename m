From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pingvin-share: init at 0.29.0
Date: Sat, 10 Feb 2024 16:39:37 +0000
Message-ID: <287565.rc1485193902@nixpkgs.nixlore.dev>
In-Reply-To: <287565.patch.924437f5de26@nixpkgs.nixlore.dev>
References: <287565@nixpkgs.nixlore.dev> <287565.patch.924437f5de26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287565#discussion_r1485193902
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pingvin-share.nix b/nixos/modules/services/web-apps/pingvin-share.nix
> @@ -0,0 +1,233 @@
> [...]
> +          PRISMA_QUERY_ENGINE_BINARY = "${prisma-engines}/bin/query-engine";
> +          PRISMA_QUERY_ENGINE_LIBRARY = "${prisma-engines}/lib/libquery_engine.node";
> +          PRISMA_INTROSPECTION_ENGINE_BINARY = "${prisma-engines}/bin/introspection-engine";
> +          PRISMA_FMT_BINARY = "${prisma-engines}/bin/prisma-fmt";
> +
> +          PORT = "${toString cfg.backend.port}";
> +          DATABASE_URL = "file:${cfg.settings.dataDir}/pingvin-share.db?connection_limit=1";
> +          DATA_DIRECTORY = "${cfg.settings.dataDir}";

```suggestion
          PORT = toString cfg.backend.port;
          DATABASE_URL = "file:${cfg.settings.dataDir}/pingvin-share.db?connection_limit=1";
          DATA_DIRECTORY = cfg.settings.dataDir;
```
