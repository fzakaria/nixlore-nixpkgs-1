From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Wed, 05 Mar 2025 18:22:33 +0000
Message-ID: <386368.rc1981938629@nixpkgs.nixlore.dev>
In-Reply-To: <386368.patch.12779dc09152@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev> <386368.patch.12779dc09152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#discussion_r1981938629
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -0,0 +1,407 @@
> [...]
> +
> +    for wallpaper in config('style', 'wallpapers'):
> +        config_file += f'''wallpaper: {get_copied_path_uri(wallpaper, 'wallpapers')}\n'''
> +
> +    config_file += f'''wallpaper_style: {config('style', 'wallpaperStyle')}\n'''
> +    if config('style', 'backdrop'): config_file += f'''backdrop: {config('style', 'backdrop')}\n'''
> +
> +    if config('style', 'interface', 'resolution'): config_file += f'''interface_resolution: {config('style', 'interface', 'resolution')}\n'''

There seems to be quite some code duplication here
