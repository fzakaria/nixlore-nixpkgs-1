From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scarab: Apply scaling factor in Wayland
Date: Tue, 05 Nov 2024 22:38:54 +0000
Message-ID: <348427.rc1830092667@nixpkgs.nixlore.dev>
In-Reply-To: <348427.patch.59ed3fa2c48d@nixpkgs.nixlore.dev>
References: <348427@nixpkgs.nixlore.dev> <348427.patch.59ed3fa2c48d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348427#discussion_r1830092667
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/scarab/scaling-settings.bash b/pkgs/tools/games/scarab/scaling-settings.bash
> @@ -0,0 +1,17 @@
> [...]
> +if [[ -z "${AVALONIA_GLOBAL_SCALE_FACTOR-}" ]]; then
> +    # Attempt to get GNOME desktop interface scaling factor
> +    AVALONIA_GLOBAL_SCALE_FACTOR="$(gsettings get org.gnome.desktop.interface scaling-factor | cut --delimiter=' ' --fields=2)"
> +fi
> +
> +if [[ -z "${AVALONIA_GLOBAL_SCALE_FACTOR-}" ]]; then
> +    # Attempt to get scaling factor from X FreeType DPI setting
> +    dpi="$(xrdb -get Xft.dpi)"

Should we check for existence of `xrdb`?
