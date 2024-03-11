From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-gtk: fix nix derivation for build scripts
Date: Mon, 11 Mar 2024 15:48:06 +0000
Message-ID: <290297.rc1519952928@nixpkgs.nixlore.dev>
In-Reply-To: <290297.rc1518388231@nixpkgs.nixlore.dev>
References: <290297@nixpkgs.nixlore.dev> <290297.rc1518388231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290297#discussion_r1519952928
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-gtk/create-theme.patch b/pkgs/data/themes/catppuccin-gtk/create-theme.patch
> @@ -0,0 +1,26 @@
> [...]
> + 
> +     try:
> +@@ -34,7 +34,11 @@ def create_theme(types: List[str], accents: List[str], dest: str, link: bool = F
> +             os.chdir(work_dir)
> +             subprocess.call("./build.sh", shell=True) # Rebuild all scss
> +             subprocess.call(install_cmd, shell=True) # Install the theme globally for you
> +-            subprocess.call("git reset --hard HEAD", shell=True)  # reset colloid repo to original state
> ++            # subprocess.call("git reset --hard HEAD", shell=True)  # reset colloid repo to original state

That's correct the build scripts assumes colloid is a submodule but this derivation uses `colloid-gtk-theme` as an input.
