From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensta: init at 0-unstable-2025-04-24
Date: Fri, 25 Apr 2025 10:25:12 +0000
Message-ID: <401446.rc2059980597@nixpkgs.nixlore.dev>
In-Reply-To: <401446.patch.505b0253a1de@nixpkgs.nixlore.dev>
References: <401446@nixpkgs.nixlore.dev> <401446.patch.505b0253a1de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401446#discussion_r2059980597
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensta/package.nix b/pkgs/by-name/op/opensta/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    flex
> +    git
> +    eigen
> +    cudd
> +    swig
> +  ];
> +
> +  buildInputs = lib.optional stdenv.isLinux libzip ++ [ tcl ];

I fear you may have mixed up a few build and run‐time dependencies. This often works for native builds because the default `stdenv` is very lax, but it will probably break cross builds. Enabling `strictDeps` is very helpful to diagnose the issues.

```suggestion
  strictDeps = true;

  nativeBuildInputs = [
    cmake
    bison
    flex
    git
    swig
    tcl
  ];

  buildInputs = lib.optional stdenv.isLinux libzip ++ [
    cudd
    eigen
    flex
    tcl
  ];
```
