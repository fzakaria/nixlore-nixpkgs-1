From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scarab: Apply scaling factor in Wayland
Date: Tue, 05 Nov 2024 23:26:17 +0000
Message-ID: <348427.rc1830205232@nixpkgs.nixlore.dev>
In-Reply-To: <348427.rc1830095318@nixpkgs.nixlore.dev>
References: <348427@nixpkgs.nixlore.dev> <348427.rc1830095318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348427#discussion_r1830205232
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/scarab/scaling-settings.bash b/pkgs/tools/games/scarab/scaling-settings.bash
> @@ -0,0 +1,17 @@
> [...]
> +    AVALONIA_GLOBAL_SCALE_FACTOR="$(gsettings get org.gnome.desktop.interface scaling-factor | cut --delimiter=' ' --fields=2)"
> +fi
> +
> +if [[ -z "${AVALONIA_GLOBAL_SCALE_FACTOR-}" ]]; then
> +    # Attempt to get scaling factor from X FreeType DPI setting
> +    dpi="$(xrdb -get Xft.dpi)"
> +    if [[ -n "$dpi" ]]; then
> +        AVALONIA_GLOBAL_SCALE_FACTOR=$(echo "scale=2; $dpi/96" | bc)

Bash only does integer arithmetic, so it would return a non-zero exit code in case of non-integer scaling. We should probably support non-integer scaling if possible. We could of course try integer arithmetic first, but that would make the code a good bit more complex.
