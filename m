From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linenoise: 1.0.10 -> 1.0-34-g93b2db9
Date: Sun, 31 Dec 2023 19:57:13 +0000
Message-ID: <276618.rc1438924336@nixpkgs.nixlore.dev>
In-Reply-To: <276618.patch.f24dc6400176@nixpkgs.nixlore.dev>
References: <276618@nixpkgs.nixlore.dev> <276618.patch.f24dc6400176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276618#discussion_r1438924336
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/linenoise/default.nix b/pkgs/development/libraries/linenoise/default.nix
> @@ -1,29 +1,36 @@
> [...]
> -  buildPhase = ./create-pkg-config-file.sh;
> +  nativeBuildInputs = [ validatePkgConfig ];
> +
> +  buildPhase = ''
> +    $CC -c -gctf -gdwarf -o linenoise.o linenoise.c
> +    $CC -shared -o liblinenoise.so linenoise.o
> +    $AR rcs liblinenoise.a linenoise.o
> +  '';

```suggestion
  buildPhase = ''
    runHook preBuild

    $CC -c -gctf -gdwarf -o linenoise.o linenoise.c
    $CC -shared -o liblinenoise.so linenoise.o
    $AR rcs liblinenoise.a linenoise.o

    runHook postBuild
  '';
```
please add our hooks
