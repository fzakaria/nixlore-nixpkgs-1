From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnu-cobol: 3.1.2 -> 3.2
Date: Fri, 26 Jul 2024 22:39:32 +0000
Message-ID: <328342.rc1693657855@nixpkgs.nixlore.dev>
In-Reply-To: <328342.patch.5df7117630c0@nixpkgs.nixlore.dev>
References: <328342@nixpkgs.nixlore.dev> <328342.patch.5df7117630c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328342#discussion_r1693657855
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gnu-cobol/default.nix b/pkgs/development/compilers/gnu-cobol/default.nix
> @@ -51,14 +53,27 @@ stdenv.mkDerivation rec {
> [...]
>    preConfigure = ''
>      autoconf
>      aclocal
>      automake
> +  '' + lib.optionalString (stdenv.isDarwin) ''
> +    # when building with nix on darwin, configure will use GNU strip,
> +    # which fails due to using --strip-unneeded, which is not supported
> +    substituteInPlace configure --replace-warn '"GNU strip"' 'FAKE GNU strip'

```suggestion
    substituteInPlace configure --replace-fail '"GNU strip"' 'FAKE GNU strip'
```
