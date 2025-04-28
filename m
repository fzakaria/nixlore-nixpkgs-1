From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: use GNU bintools for extractCmd
Date: Mon, 28 Apr 2025 03:44:06 +0000
Message-ID: <379014.c2833906739@nixpkgs.nixlore.dev>
In-Reply-To: <379014@nixpkgs.nixlore.dev>
References: <379014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379014#issuecomment-2833906739
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Background: GNU binutils is blocked from the Darwin bootstrap because it has been pulled accidentally into it in the past. Its Darwin support is lacking, so using it on Darwin is usually a mistake.

While `llvm-strings` (which is the default on Darwin in nixpkgs instead of the one from cctools) doesn’t support `-d`, it’s possible to accomplish the same thing using `otool` and some Bash.

```
x=$(llvm-otool -Xvs __TEXT __cstring "$1"; printf "%s" "${x@E}" | sed -n '/^makeCWrapper/,/^$/ p'
```

> And this works:
> 
> ```
> diff --git a/pkgs/by-name/ma/makeBinaryWrapper/package.nix b/pkgs/by-name/ma/makeBinaryWrapper/package.nix
> index 79c43de2fa47..749851d547e2 100644
> --- a/pkgs/by-name/ma/makeBinaryWrapper/package.nix
> +++ b/pkgs/by-name/ma/makeBinaryWrapper/package.nix
> @@ -6,7 +6,6 @@
>    writeShellScript,
>    tests,
>    cc ? targetPackages.stdenv.cc,
> -  bintools,
>    sanitizers ? [ ],
>  }:
> 
> @@ -26,7 +25,7 @@ makeSetupHook {
>    passthru = {
>      # Extract the function call used to create a binary wrapper from its embedded docstring
>      extractCmd = writeShellScript "extract-binary-wrapper-cmd" ''
> -      ${bintools.targetPrefix}strings -dw "$1" | sed -n '/^makeCWrapper/,/^$/ p'
> +      ${targetPackages.gnuStdenv.cc.bintools.targetPrefix}strings -dw "$1" | sed -n '/^makeCWrapper/,/^$/ p'
>      '';
> 
>      tests = tests.makeBinaryWrapper;
> ```
> 
> Pushing the latter.

That doesn’t trigger the block in the bootstrap? Interesting. I’m fine with it if so.
