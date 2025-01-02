From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wallpaper-compat-hook: init
Date: Thu, 02 Jan 2025 22:32:49 +0000
Message-ID: <369862.rc1901318724@nixpkgs.nixlore.dev>
In-Reply-To: <369862.rc1901180110@nixpkgs.nixlore.dev>
References: <369862@nixpkgs.nixlore.dev> <369862.rc1901180110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369862#discussion_r1901318724
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wallpaper-compat-hook/setup-hook.sh b/pkgs/by-name/wa/wallpaper-compat-hook/setup-hook.sh
> @@ -0,0 +1,76 @@
> [...]
> +
> +  local backgrounds_dir="$out/share/backgrounds"
> +  local wallpapers_dir="$out/share/wallpapers"
> +
> +  # Default name, if there isn't already one that we can use
> +  local default_wallpaper_name=$(echo "$pname" | sed 's/wallpapers\?//i' | sed 's/^-//' | sed 's/-$//')
> +  # Detect if there is an existing directory in $backgrounds_dir that we can co-opt. If there are multiple, keep the default name.
> +  local existing_wallpaper_dirs=($(find "$backgrounds_dir" -mindepth 1 -maxdepth 1 -type d))

I don't understand your point, this glob expansion and the `find` invocation should be equivalent, while handling spaces etc... better and not spawning an external command.
