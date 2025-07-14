From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: Add `env` argument
Date: Mon, 14 Jul 2025 20:46:35 +0000
Message-ID: <424368.rc2205782025@nixpkgs.nixlore.dev>
In-Reply-To: <424368.patch.d3e4f784aa1b@nixpkgs.nixlore.dev>
References: <424368@nixpkgs.nixlore.dev> <424368.patch.d3e4f784aa1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424368#discussion_r2205782025
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -985,24 +1003,45 @@ lib.fix (
> [...]
> +                # > may sometimes be impossible to cross-compile). At least
> +                # > that would be my assumption.
> +                #
> +                # [1]: https://github.com/NixOS/nixpkgs/pull/424368#discussion_r2202683378
> +                LOCALE_ARCHIVE = "${buildPackages.glibcLocales}/lib/locale/locale-archive";
> +              }
> +              // env';
> +          }) "echo $nativeBuildInputs $buildInputs > $out";

Redundant.

```suggestion
          } "echo $nativeBuildInputs $buildInputs > $out";
```
