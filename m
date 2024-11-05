From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scarab: Apply scaling factor in Wayland
Date: Tue, 05 Nov 2024 23:37:30 +0000
Message-ID: <348427.rc1830212421@nixpkgs.nixlore.dev>
In-Reply-To: <348427.rc1829942769@nixpkgs.nixlore.dev>
References: <348427@nixpkgs.nixlore.dev> <348427.rc1829942769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348427#discussion_r1830212421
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

Since it doesn't make sense to run Scarab in a pure shell, and since non-GNOME users probably won't have `gsettings`, I think you're right that we shouldn't pull it in. Done.
