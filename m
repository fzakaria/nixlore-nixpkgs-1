From: "james-atkins" <james-atkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] spliit: init at 1.19.1
Date: Sat, 19 Apr 2025 20:00:58 +0000
Message-ID: <394621.rc2051569701@nixpkgs.nixlore.dev>
In-Reply-To: <394621.patch.3a650273c41e@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev> <394621.patch.3a650273c41e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621#discussion_r2051569701
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spliit/package.nix b/pkgs/by-name/sp/spliit/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +      --run "node_modules/.bin/prisma migrate deploy" \
> +      --add-flags start \
> +
> +    runHook postInstall
> +  '';
> +
> +  # Skip postinstall which runs prisma commands
> +  npmFlags = [ "--ignore-scripts" ];

I also have

```nix
 npmPruneFlags = [ "--ignore-scripts" "--omit=optional" "--omit=dev" ];
```

that I copied from the [dockerfile](https://github.com/spliit-app/spliit/blob/main/Dockerfile#L34). It might reduce the closure size a bit
