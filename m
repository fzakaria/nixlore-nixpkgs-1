From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-web: init at 0.9.5
Date: Sun, 22 Sep 2024 02:42:14 +0000
Message-ID: <325824.rc1769698937@nixpkgs.nixlore.dev>
In-Reply-To: <325824.patch.c0d4dcc6fdb1@nixpkgs.nixlore.dev>
References: <325824@nixpkgs.nixlore.dev> <325824.patch.c0d4dcc6fdb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325824#discussion_r1769698937
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-web/package.nix b/pkgs/by-name/en/ente-web/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    nodejs
> +  ];
> +
> +  # See: https://github.com/ente-io/ente/blob/main/web/apps/photos/.env
> +  env = lib.optionals (extraBuildEnv != null) extraBuildEnv;
> +
> +  installPhase = ''
> +    cp -r apps/photos/out $out

```suggestion
    runHook preInstall

    cp -r apps/photos/out $out

    runHook postInstall
```
