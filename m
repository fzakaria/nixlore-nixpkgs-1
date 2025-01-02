From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wallpaper-compat-hook: init
Date: Thu, 02 Jan 2025 22:36:29 +0000
Message-ID: <369862.rc1901320642@nixpkgs.nixlore.dev>
In-Reply-To: <369862.rc1901185679@nixpkgs.nixlore.dev>
References: <369862@nixpkgs.nixlore.dev> <369862.rc1901185679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369862#discussion_r1901320642
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wallpaper-compat-hook/setup-hook.sh b/pkgs/by-name/wa/wallpaper-compat-hook/setup-hook.sh
> @@ -0,0 +1,76 @@
> [...]
> +
> +      # Search wallpapers_dir for same image. If not found, create a wallpaper called $wallpaper_name-$image (without extension)
> +      if [[ ! -f "$wallpapers_dir/$wallpaper_name/contents/images/$image" ]]; then
> +        echo "wallpaperCompatHook: Creating wallpaper $wallpaper_name-$image"
> +        mkdir -p "$wallpapers_dir/$wallpaper_name-$image_no_ext/contents/images"
> +        ln -s "$image_file" "$wallpapers_dir/$wallpaper_name-$image_no_ext/contents/images/$(identify -format "%wx%h" "$image_file").$image_ext"
> +        added_wallpapers+=($(basename "$wallpapers_dir/$wallpaper_name-$image_no_ext"))
> +        cat >> $wallpapers_dir/$wallpaper_name-$image_no_ext/metadata.desktop <<_EOF

For this and the below, no, because the file doesn't exist because the directory was only just created. If the directory existed, this code path wouldn't be run.
