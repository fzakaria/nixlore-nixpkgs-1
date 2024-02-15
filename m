From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Thu, 15 Feb 2024 18:34:08 +0000
Message-ID: <287852.rc1491447746@nixpkgs.nixlore.dev>
In-Reply-To: <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1491447746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/unwrapped.nix b/pkgs/development/compilers/factor-lang/unwrapped.nix
> @@ -0,0 +1,107 @@
> [...]
> +    runHook preInstall
> +    mkdir -p $out/lib/factor
> +    cp -r factor factor.image libfactor.a libfactor-ffi-test.so \
> +        LICENSE.txt README.md basis core extra misc $out/lib/factor
> +
> +    # install fuel mode for emacs
> +    mkdir -p $out/share/emacs/site-lisp
> +    (cd $out/share/emacs/site-lisp; ln -s ../../../lib/factor/misc/fuel/*.el .)

```suggestion
    ln -s $out/lib/factor/misc/fuel/*.el $out/share/emacs/site-lisp/
```
that should be the same
