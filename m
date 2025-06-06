From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doom64ex-minus: init at 1
Date: Fri, 06 Jun 2025 14:23:08 +0000
Message-ID: <303690.rc2132297152@nixpkgs.nixlore.dev>
In-Reply-To: <303690.rc2130291085@nixpkgs.nixlore.dev>
References: <303690@nixpkgs.nixlore.dev> <303690.rc2130291085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303690#discussion_r2132297152
X-GitHub-Login: dwt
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

[Something like this perhaps](https://github.com/NixOS/nixpkgs/pull/388021/commits/518e9cad92e4fd8c9f0e88242a59b07defc4bb8b?diff=unified&w=0)?

To me, if this file is required to run the binary, it very much belongs into the build. But I would especially value to have the hash (and it's check) of said data file be part of the derivation, to ensure that I as the user have an untampered version.
