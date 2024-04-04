From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sillytavern: init at 1.11.5
Date: Thu, 04 Apr 2024 19:45:03 +0000
Message-ID: <287908.rc1552331337@nixpkgs.nixlore.dev>
In-Reply-To: <287908.rc1501685585@nixpkgs.nixlore.dev>
References: <287908@nixpkgs.nixlore.dev> <287908.rc1501685585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287908#discussion_r1552331337
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sillytavern/package.nix b/pkgs/by-name/si/sillytavern/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    echo "Cleaning up fusemount"
> +    fusermount -qzu "$_config_dir/opt"
> +  }
> +
> +trap fusecleanup 1 2 3 6 15
> +
> +  fusecleanup
> +  mkdir -p "$_config_dir/opt" "$_config_dir/optdiff"

It appears that what the wrapper script is doing is creating a unified filesystem at `$_config_dir/opt`, made up of a read-only directory (`$_SHAREPREFIX` or `/usr/share/sillytavern`) with a read-write directory (`$_config_dir/optdiff`) overlaid on top of it.

I believe this means that any changes are written to files in `$_config_dir/optdiff`, while the defaults from `/usr/share/sillytavern` can be used.

This seems very complicated, and I'm not sure if it's all necessary. But it does work, and I'd suggest we just get it in while it's in a working state, and iterate from there.
