From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-web: init at 0.9.5
Date: Mon, 11 Nov 2024 17:00:52 +0000
Message-ID: <325824.rc1836968724@nixpkgs.nixlore.dev>
In-Reply-To: <325824.patch.c0d4dcc6fdb1@nixpkgs.nixlore.dev>
References: <325824@nixpkgs.nixlore.dev> <325824.patch.c0d4dcc6fdb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325824#discussion_r1836968724
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-web/package.nix b/pkgs/by-name/en/ente-web/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  nativeBuildInputs = [
> +    yarnConfigHook
> +    yarnBuildHook
> +    nodejs
> +  ];
> +
> +  # See: https://github.com/ente-io/ente/blob/main/web/apps/photos/.env
> +  env = lib.optionals (extraBuildEnv != null) extraBuildEnv;

Simplify it:

```suggestion
  env = extraBuildEnv;
```
