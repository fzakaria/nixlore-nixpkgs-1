From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go_1_23: init at 1.23rc1
Date: Sun, 23 Jun 2024 08:18:44 +0000
Message-ID: <321916.rc1650000790@nixpkgs.nixlore.dev>
In-Reply-To: <321916.patch.fb948d5f5058@nixpkgs.nixlore.dev>
References: <321916@nixpkgs.nixlore.dev> <321916.patch.fb948d5f5058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321916#discussion_r1650000790
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.23.nix b/pkgs/development/compilers/go/1.23.nix
> @@ -0,0 +1,192 @@
> [...]
> +  '');
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $GOROOT_FINAL
> +    cp -a bin pkg src lib misc api doc go.env $GOROOT_FINAL
> +    mkdir -p $out/bin
> +    ln -s $GOROOT_FINAL/bin/* $out/bin

```suggestion
    mkdir -p $out/share/go
    cp -a bin pkg src lib misc api doc go.env $out/share/go
    mkdir -p $out/bin
    ln -s $out/share/go/bin/* $out/bin
```
