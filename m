From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go_1_23: init at 1.23rc1
Date: Sun, 23 Jun 2024 08:18:17 +0000
Message-ID: <321916.rc1649999905@nixpkgs.nixlore.dev>
In-Reply-To: <321916.patch.fb948d5f5058@nixpkgs.nixlore.dev>
References: <321916@nixpkgs.nixlore.dev> <321916.patch.fb948d5f5058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321916#discussion_r1649999905
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.23.nix b/pkgs/development/compilers/go/1.23.nix
> @@ -0,0 +1,192 @@
> [...]
> +  GOROOT_BOOTSTRAP = if useGccGoBootstrap then goBootstrap else "${goBootstrap}/share/go";
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    export GOCACHE=$TMPDIR/go-cache
> +    # this is compiled into the binary
> +    export GOROOT_FINAL=$out/share/go
> +

```suggestion
```

> Setting the GOROOT_FINAL environment variable no longer has an effect (https://github.com/golang/go/issues/62047). Distributions that install the go command to a location other than $GOROOT/bin/go should install a symlink instead of relocating or copying the go binary.

https://tip.golang.org/doc/go1.23#go-command
