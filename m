From: "thelissimus" <thelissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cubical-mini: init at nightly-20241214
Date: Mon, 16 Dec 2024 11:10:48 +0000
Message-ID: <365340.rc1886629699@nixpkgs.nixlore.dev>
In-Reply-To: <365340.rc1885922757@nixpkgs.nixlore.dev>
References: <365340@nixpkgs.nixlore.dev> <365340.rc1885922757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365340#discussion_r1886629699
X-GitHub-Login: thelissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/cubical-mini/default.nix b/pkgs/development/libraries/agda/cubical-mini/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  buildPhase = ''
> +    export HOME=$TMP
> +    mkdir $HOME/.cabal
> +    touch $HOME/.cabal/config
> +
> +    make

> Potentially you can setup the cabal folders in preBuild and leave the `buildPhase` out

I tried building it locally omitting the `buildPhase` and it did not work. Turns out, one, in fact, needs to override `buildPhase` to call `make`: [`agda.section.md`](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/agda.section.md#building-agda-packages-building-agda-packages)

While writing the derivation I was guided by the existing [`cubical`](https://github.com/NixOS/nixpkgs/blob/21d7df2cae8e141691e863aa54b75ca82c946afd/pkgs/development/libraries/agda/cubical/default.nix#L19-L26) package, because both libraries are built similarly.

Taking into account your suggestions regarding build phases, I ended up with this for now:

```nix
preBuild = ''
  export HOME=$TMP
  mkdir $HOME/.cabal
  touch $HOME/.cabal/config
'';

buildPhase = ''
  runHook preBuild
  make
  runHook postBuild
'';
```
