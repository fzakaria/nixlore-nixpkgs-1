From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poac: 0.5.1 -> 0.10.1
Date: Wed, 20 Nov 2024 19:29:37 +0000
Message-ID: <342790.rc1850871359@nixpkgs.nixlore.dev>
In-Reply-To: <342790.patch.674fcaeea113@nixpkgs.nixlore.dev>
References: <342790@nixpkgs.nixlore.dev> <342790.patch.674fcaeea113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342790#discussion_r1850871359
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poac/package.nix b/pkgs/by-name/po/poac/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  buildPhase = ''
> +    mkdir -p build-out/DEPS/
> +    cp -rf ${toml11} build-out/DEPS/toml11
> +    make RELEASE=1
> +  '';
> +  installPhase = ''
> +    make install PREFIX=$out
> +  '';

```suggestion
  installFlags = [ "PREFIX=${placeholder "out"}" ];
```
