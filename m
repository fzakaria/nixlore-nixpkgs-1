From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doom64ex-minus: init at 1
Date: Fri, 06 Jun 2025 13:41:26 +0000
Message-ID: <303690.rc2132224505@nixpkgs.nixlore.dev>
In-Reply-To: <303690.rc2130291085@nixpkgs.nixlore.dev>
References: <303690@nixpkgs.nixlore.dev> <303690.rc2130291085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303690#discussion_r2132224505
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doom64ex-minus/package.nix b/pkgs/by-name/do/doom64ex-minus/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +      DOOM 64 Remastered release. To extract it from the GOG
> +      installer, run:
> +      ``` bash
> +      nix-shell -p innoextract.out --run \
> +      'innoextract -g /path/to/installer.exe \
> +      -I DOOM64.WAD -d ~/.local/share/doom64ex-minus'
> +      ```
> +    '';

Are there any example packages I could reference where the input is optional? I understand the convenience of including the WAD as an input, but requiring the game data when it's not necessary to actually build also requires the user to `nix-store --add-fixed sha256` the file. If there's a middle-ground where the user can choose what to do, I think that's best.
