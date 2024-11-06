From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scarab: Apply scaling factor in Wayland
Date: Wed, 06 Nov 2024 00:25:42 +0000
Message-ID: <348427.rc1830241903@nixpkgs.nixlore.dev>
In-Reply-To: <348427.patch.59ed3fa2c48d@nixpkgs.nixlore.dev>
References: <348427@nixpkgs.nixlore.dev> <348427.patch.59ed3fa2c48d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348427#discussion_r1830241903
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/scarab/scaling-settings.bash b/pkgs/tools/games/scarab/scaling-settings.bash
> @@ -0,0 +1,24 @@
> +# Keep existing value if it is already non-empty
> +if [[ -z "${AVALONIA_GLOBAL_SCALE_FACTOR-}" ]] && type gsettings >/dev/null; then
> +    echo 'Attempting to get GNOME desktop interface scaling factor'

I would probably have made these echos go to stderr, since this is a wrapper.
