From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3lock-fancy: unstable-2018-11-25 -> unstable-2023-04-28
Date: Mon, 25 Mar 2024 02:00:26 +0000
Message-ID: <297859.rc1536981146@nixpkgs.nixlore.dev>
In-Reply-To: <297859.patch.5e9ce01f9b58@nixpkgs.nixlore.dev>
References: <297859@nixpkgs.nixlore.dev> <297859.patch.5e9ce01f9b58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297859#discussion_r1536981146
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/lock-fancy.nix b/pkgs/applications/window-managers/i3/lock-fancy.nix
> @@ -1,54 +1,65 @@
> [...]
>      rm Makefile
> +  '' + lib.optionalString (screenshotCommand != "") ''
> +    sed -i i3lock-fancy \
> +      -e "s|shot=(import -silent -window root)|shot=(${screenshotCommand})|";
>    '';
>  
>    installPhase = ''
>      mkdir -p $out/bin $out/share/i3lock-fancy/icons

Just missing the preInstall hook here
