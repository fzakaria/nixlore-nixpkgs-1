From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] elm: refactor file structure
Date: Thu, 28 Mar 2024 17:09:15 +0000
Message-ID: <299780.rc1543333005@nixpkgs.nixlore.dev>
In-Reply-To: <299780.patch.13b12a92814b@nixpkgs.nixlore.dev>
References: <299780@nixpkgs.nixlore.dev> <299780.patch.13b12a92814b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299780#discussion_r1543333005
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/update.sh b/pkgs/development/compilers/elm/update.sh
> @@ -1,13 +1,21 @@
> [...]
> +cabal2nix 'https://github.com/zwilias/elm-instrument' --revision '0.0.7' > packages/ghc8_10/elm-instrument/default.nix
> +for subpath in 'avh4-lib' 'elm-format-lib' 'elm-format-markdown' 'elm-format-test-lib'; do
> +  cabal2nix 'https://github.com/avh4/elm-format' --revision '0.8.7' \
> +    --subpath $subpath > packages/ghc9_2/elm-format/${subpath}.nix
> +done
> +cabal2nix 'https://github.com/avh4/elm-format' --revision '0.8.7' > packages/ghc9_2/elm-format/elm-format.nix
> +cabal2nix 'https://github.com/stoeffel/elmi-to-json' --revision '1.3.0' > packages/ghc8_10/elmi-to-json/default.nix
> +cabal2nix 'https://github.com/ekmett/ansi-wl-pprint' --revision 'v0.6.8.1' > packages/ghc9_6/ansi-wl-pprint/default.nix

good idea to add these :+1:
