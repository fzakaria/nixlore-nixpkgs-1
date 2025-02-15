From: "karb94" <karb94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opentelemetry-instrumentation-sqlalchemy: init at 0.50b0
Date: Sat, 15 Feb 2025 18:31:07 +0000
Message-ID: <379424.rc1957170958@nixpkgs.nixlore.dev>
In-Reply-To: <379424.rc1957112613@nixpkgs.nixlore.dev>
References: <379424@nixpkgs.nixlore.dev> <379424.rc1957112613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379424#discussion_r1957170958
X-GitHub-Login: karb94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-sqlalchemy/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-sqlalchemy/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    aiosqlite
> +    opentelemetry-api
> +    opentelemetry-instrumentation
> +    opentelemetry-semantic-conventions
> +    packaging
> +    sqlalchemy
> +    wrapt
> +  ];

I had `sqlalchemy` as a hard dependency because [it is required to import the module](https://github.com/open-telemetry/opentelemetry-python-contrib/blob/2480f4e846286df1d0ae0a6a0bc7293bc9c88813/instrumentation/opentelemetry-instrumentation-sqlalchemy/src/opentelemetry/instrumentation/sqlalchemy/__init__.py#L101). The import check won't succed otherwise. To be honest, it would be quite odd to have `sqlalchemy` as an optional dependency when it is part of the name of the package.
