From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freediameter: init at 1.5.0-unstable-2025-03-16
Date: Fri, 02 May 2025 07:56:35 +0000
Message-ID: <403214.rc2071243405@nixpkgs.nixlore.dev>
In-Reply-To: <403214.patch.b791dac98f77@nixpkgs.nixlore.dev>
References: <403214@nixpkgs.nixlore.dev> <403214.patch.b791dac98f77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403214#discussion_r2071243405
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freediameter/package.nix b/pkgs/by-name/fr/freediameter/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    bison
> +    lksctp-tools
> +    libidn2
> +    libgcrypt
> +    gnutls
> +  ];
> +
> +  configurePhase = ''

Please add the `pre` and `post` hooks whenever you override the phases (goes for all phases, not just this. [see docs](https://github.com/NixOS/nixpkgs/blob/beddf554ee9fbc87dd5ed9f06f42c9d92f40c704/doc/stdenv/stdenv.chapter.md#phases-sec-stdenv-phases)).

```suggestion
  configurePhase = ''
    runHook preConfigure

    mkdir -p build
    cd build
    cmake ..

    runHook postConfigure
  '';
```

Else, you can write to the hooks, directly. For example, you'd use `postConfigure = ` instead of `configurePhase = `. For example:

```
  postConfigure = ''
    mkdir -p build
    cd build
    cmake ..
  '';
```
