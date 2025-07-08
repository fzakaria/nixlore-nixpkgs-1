From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghcjs: remove at 8.10.7
Date: Tue, 08 Jul 2025 15:15:51 +0000
Message-ID: <422342.rc2192808195@nixpkgs.nixlore.dev>
In-Reply-To: <422342.patch.7b5b5fe515d4@nixpkgs.nixlore.dev>
References: <422342@nixpkgs.nixlore.dev> <422342.patch.7b5b5fe515d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422342#discussion_r2192808195
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
> @@ -137,39 +130,37 @@ else
> [...]
> -            # $dynamicLinksDir
> -            cp $f $f-tmp
> -            rm $f
> -            sed "N;s,dynamic-library-dirs:\s*.*\n,dynamic-library-dirs: $dynamicLinksDir\n," $f-tmp > $f
> -            rm $f-tmp
> -          done
> -        ''
> -      )

Hard to tell what exactly changed in this commit because github diff only shows one single dark red/green block here.
I take it you only removed `&& !isGhcjs` and then did nix-fmt?
