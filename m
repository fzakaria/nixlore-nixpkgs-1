From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: init
Date: Sun, 20 Oct 2024 16:20:10 +0000
Message-ID: <342365.rc1807883872@nixpkgs.nixlore.dev>
In-Reply-To: <342365.rc1807772220@nixpkgs.nixlore.dev>
References: <342365@nixpkgs.nixlore.dev> <342365.rc1807772220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342365#discussion_r1807883872
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
> @@ -0,0 +1,267 @@
> [...]
> +      EDOPRO_DIR="''${XDG_DATA_HOME:-$HOME/.local/share}/edopro"
> +
> +      if [ ! -d $EDOPRO_DIR ]; then
> +          mkdir -p $EDOPRO_DIR
> +          cp -r ${assets.src}/{${assetsToCopy}} $EDOPRO_DIR
> +
> +          find $EDOPRO_DIR -type d -exec chmod u=rwx,go-rwx {} +
> +          find $EDOPRO_DIR -type f -exec chmod u=rw,go-rwx {} +

After testing it does work.
