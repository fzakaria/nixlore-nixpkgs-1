From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyroveil: init at 0-unstable-2025-05-28
Date: Sun, 22 Jun 2025 18:41:17 +0000
Message-ID: <419051.rc2160427924@nixpkgs.nixlore.dev>
In-Reply-To: <419051.patch.53e30139537e@nixpkgs.nixlore.dev>
References: <419051@nixpkgs.nixlore.dev> <419051.patch.53e30139537e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419051#discussion_r2160427924
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyroveil/package.nix b/pkgs/by-name/py/pyroveil/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  ];
> +
> +  init = ./init.sh;
> +
> +  postInstall = ''
> +    mkdir -p "$out/share/pyroveil"
> +    cp -r ../hacks "$out/share/pyroveil"
> +    install -D "$init" "$out/bin/pyroveil-init"

```suggestion
    install -D "${./init.sh}" "$out/bin/pyroveil-init"
```
