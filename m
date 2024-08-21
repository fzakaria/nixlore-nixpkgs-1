From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hook.sh: split out `cmakeDefaultFlags`
Date: Wed, 21 Aug 2024 18:23:34 +0000
Message-ID: <335682.rc1725529600@nixpkgs.nixlore.dev>
In-Reply-To: <335682.patch.fefeb960682a@nixpkgs.nixlore.dev>
References: <335682@nixpkgs.nixlore.dev> <335682.patch.fefeb960682a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335682#discussion_r1725529600
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
> @@ -47,21 +27,21 @@ cmakeConfigurePhase() {
> [...]
> -    prependToVar cmakeFlags "-DCMAKE_AR=$(command -v $AR)"
> -    prependToVar cmakeFlags "-DCMAKE_RANLIB=$(command -v $RANLIB)"
> -    prependToVar cmakeFlags "-DCMAKE_STRIP=$(command -v $STRIP)"
> +    cmakeDefaultFlags+=("-DCMAKE_CXX_COMPILER=$CXX")
> +    cmakeDefaultFlags+=("-DCMAKE_C_COMPILER=$CC")
> +    cmakeDefaultFlags+=("-DCMAKE_AR=$(command -v $AR)")
> +    cmakeDefaultFlags+=("-DCMAKE_RANLIB=$(command -v $RANLIB)")
> +    cmakeDefaultFlags+=("-DCMAKE_STRIP=$(command -v $STRIP)")

Why `cmakeDefaultFlags+=(` on every line and not the style that I proposed earlier?

I think this is much easier to read:

```suggestion
    cmakeDefaultFlags+=(
      "-DCMAKE_CXX_COMPILER=$CXX"
      "-DCMAKE_C_COMPILER=$CC"
      "-DCMAKE_AR=$(command -v $AR)"
      "-DCMAKE_RANLIB=$(command -v $RANLIB)"
      "-DCMAKE_STRIP=$(command -v $STRIP)"
    ...
    )
```

I think this can take all of the flags, including their comments etc. in one `cmakeDefaultFlags+=(...)` statement. Of course except those which are behind `if`s.
