From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wallpaper-compat-hook: init
Date: Thu, 02 Jan 2025 19:15:43 +0000
Message-ID: <369862.rc1901185983@nixpkgs.nixlore.dev>
In-Reply-To: <369862.patch.e010d76621e0@nixpkgs.nixlore.dev>
References: <369862@nixpkgs.nixlore.dev> <369862.patch.e010d76621e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369862#discussion_r1901185983
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wallpaper-compat-hook/setup-hook.sh b/pkgs/by-name/wa/wallpaper-compat-hook/setup-hook.sh
> @@ -0,0 +1,76 @@
> [...]
> +        ln -s "$image_file" "$wallpapers_dir/$wallpaper_name-$image_no_ext/contents/images/$(identify -format "%wx%h" "$image_file").$image_ext"
> +        added_wallpapers+=($(basename "$wallpapers_dir/$wallpaper_name-$image_no_ext"))
> +        cat >> $wallpapers_dir/$wallpaper_name-$image_no_ext/metadata.desktop <<_EOF
> +[Desktop Entry]
> +Name=$image_no_ext
> +X-KDE-PluginInfo-Name=$wallpaper_name-$image_no_ext
> +_EOF
> +        cat >> $wallpapers_dir/$wallpaper_name-$image_no_ext/metadata.json <<_EOF

Same question.
```suggestion
        cat >> "$wallpapers_dir/$wallpaper_name-$image_no_ext/metadata.json" <<_EOF
```
