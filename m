From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix redirected and broken URLs
Date: Thu, 02 Nov 2023 14:27:26 +0000
Message-ID: <264442.rc1380236197@nixpkgs.nixlore.dev>
In-Reply-To: <264442.patch.e30f48be9482@nixpkgs.nixlore.dev>
References: <264442@nixpkgs.nixlore.dev> <264442.patch.e30f48be9482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264442#discussion_r1380236197
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/upload-nixos-package-list-to-hackage.sh b/maintainers/scripts/haskell/upload-nixos-package-list-to-hackage.sh
> @@ -39,5 +39,5 @@ fi
>  package_list="$(nix-build -A haskell.package-list)/nixos-hackage-packages.csv"
>  username=$(grep "^username:" "$CABAL_DIR/config" | sed "s/^username: //")
>  password_command=$(grep "^password-command:" "$CABAL_DIR/config" | sed "s/^password-command: //")
> -curl -u "$username:$($password_command | head -n1)" --digest -H "Content-type: text/csv" -T "$package_list" http://hackage.haskell.org/distro/NixOS/packages.csv
> +curl -u "$username:$($password_command | head -n1)" --digest -H "Content-type: text/csv" -T "$package_list" https://hackage.haskell.org/distro/NixOS/packages.csv

Thanks!
