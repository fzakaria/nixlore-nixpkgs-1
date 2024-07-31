From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Wed, 31 Jul 2024 01:16:46 +0000
Message-ID: <287852.rc1697772925@nixpkgs.nixlore.dev>
In-Reply-To: <287852.rc1697694804@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.rc1697694804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1697772925
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/mk-factor-application.nix b/pkgs/development/compilers/factor-lang/mk-factor-application.nix
> @@ -0,0 +1,115 @@
> [...]
> +            nl
> +        ] if ;
> +
> +    MAIN: deploy-me
> +  '';
> +in stdenv.mkDerivation ((builtins.removeAttrs attrs [
> +  "stdenv" "buildPhase" "installPhase"
> +]) // {

To allow `mkFactorApplication` to take `finalAttrs: { ... }`, we need to remove

```
(builtins.removeAttrs attrs [ "stdenv" "buildPhase" "installPhase" ]) //
```

And adopt the `overrideAttrs`-based pattern.

```nix
fpArgs:
(stdenv.mkDerivation fpArgs).overrideAttrs (
  finalAttrs:
  {
    ...
  }@attrs:
  {
    ...
  }
)
```

In the current implementation, you already overwrite `buildPhase` and `installPhase`, making removing them from `attrs` unnecessary before passing them down to `stdenv.mkDerivaiton`.
