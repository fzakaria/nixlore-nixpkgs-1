From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bump elmPackages
Date: Tue, 01 Oct 2024 13:31:18 +0000
Message-ID: <344866.rc1782825965@nixpkgs.nixlore.dev>
In-Reply-To: <344866.rc1779281222@nixpkgs.nixlore.dev>
References: <344866@nixpkgs.nixlore.dev> <344866.rc1779281222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344866#discussion_r1782825965
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/node/generate-node-packages.sh b/pkgs/development/compilers/elm/packages/node/generate-node-packages.sh
> @@ -10,3 +10,5 @@ $(nix-build $ROOT -A nodePackages.node2nix --no-out-link)/bin/node2nix \
>      -o node-packages.nix \
>      -c node-composition.nix \
>      --no-copy-node-env -e ../../../../node-packages/node-env.nix
> +# well, elm-pages requires two different version of esbuild so we twist it's wrist to only use one
> +sed -i 's/sources."esbuild-0.19.12"/sources."esbuild-0.21.5"/' node-packages.nix

Not sure how to do this, since this is a shell script and it doesn't have `substituteInPlace`.
