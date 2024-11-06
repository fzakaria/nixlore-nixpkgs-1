From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scarab: Apply scaling factor in Wayland
Date: Wed, 06 Nov 2024 00:01:55 +0000
Message-ID: <348427.rc1830227745@nixpkgs.nixlore.dev>
In-Reply-To: <348427.rc1829941672@nixpkgs.nixlore.dev>
References: <348427@nixpkgs.nixlore.dev> <348427.rc1829941672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348427#discussion_r1830227745
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/scarab/scaling-settings.bash b/pkgs/tools/games/scarab/scaling-settings.bash
> @@ -0,0 +1,17 @@
> +# Keep existing value if it is already non-empty
> +if [[ -z "${AVALONIA_GLOBAL_SCALE_FACTOR-}" ]]; then
> +    # Attempt to get GNOME desktop interface scaling factor
> +    AVALONIA_GLOBAL_SCALE_FACTOR="$(gsettings get org.gnome.desktop.interface scaling-factor | cut --delimiter=' ' --fields=2)"

Fixed by assuming that a zero from `gsettings` means I'd also get the same or another meaningless value from `xrdb`, and simply unsetting the scaling factor if that happens.
