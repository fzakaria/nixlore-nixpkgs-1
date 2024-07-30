From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Tue, 30 Jul 2024 23:00:23 +0000
Message-ID: <287852.rc1697694804@nixpkgs.nixlore.dev>
In-Reply-To: <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1697694804
X-GitHub-Login: jian-lin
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

@ShamrockLee suggests not using this pattern for new build helpers (builders) [here][1].  I feel the same.

`stdenv` can be renamed.  `buildPhase` and `installPhase` can be just deleted.  After that, this code can be used:

```nix
args: (stdenv.mkDerivation args).overrideAttrs (finalAttrs:

{
  ...
}@attrs:

{
  ...
}
```

or use `lib.extendMkDerivation` from that PR:

```nix
lib.extendMkDerivation { } stdenv.mkDerivation (finalAttrs:

{
  ...
}@attrs:

{
  ...
})

```

[1]: https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-2012342972
