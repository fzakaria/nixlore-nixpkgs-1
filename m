From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {libedit,sharutils}: move env vars to `env.*`
Date: Sat, 13 Jan 2024 06:39:10 +0000
Message-ID: <280665.rc1451323686@nixpkgs.nixlore.dev>
In-Reply-To: <280665.patch.d0f90d9ca792@nixpkgs.nixlore.dev>
References: <280665@nixpkgs.nixlore.dev> <280665.patch.d0f90d9ca792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280665#discussion_r1451323686
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libedit/default.nix b/pkgs/development/libraries/libedit/default.nix
> @@ -21,9 +21,9 @@ stdenv.mkDerivation rec {
> [...]
>    # yet.
>    # https://reviews.llvm.org/D137043
> -  NIX_CFLAGS_COMPILE = lib.optional
> -    (stdenv.targetPlatform.isMusl && stdenv.cc.isClang)
> -    "-D__STDC_ISO_10646__=201103L";
> +  env.NIX_CFLAGS_COMPILE =
> +    if (stdenv.targetPlatform.isMusl && stdenv.cc.isClang)
> +    then "-D__STDC_ISO_10646__=201103L" else "";

```suggestion
    lib.optionalString (stdenv.targetPlatform.isMusl && stdenv.cc.isClang)
      "-D__STDC_ISO_10646__=201103L";
```
