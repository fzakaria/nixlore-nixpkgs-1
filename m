From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-settings-daemon: add withSystemd option
Date: Fri, 11 Oct 2024 23:28:54 +0000
Message-ID: <347859.rc1797493066@nixpkgs.nixlore.dev>
In-Reply-To: <347859.patch.d35a7075b9bf@nixpkgs.nixlore.dev>
References: <347859@nixpkgs.nixlore.dev> <347859.patch.d35a7075b9bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347859#discussion_r1797493066
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-settings-daemon/package.nix b/pkgs/by-name/gn/gnome-settings-daemon/package.nix
> @@ -71,34 +85,41 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  ];
> +  mesonFlags =
> +    [
> +      "-Dudev_dir=${placeholder "out"}/lib/udev"
> +      (lib.mesonBool "systemd" withSystemd)
> +    ]
> +    ++ lib.optionals withSystemd [
> +      "-Dgnome_session_ctl_path=${gnome-session-ctl}/libexec/gnome-session-ctl"

Looks like this is only used by the systemd service so it should be fine: https://github.com/NixOS/nixpkgs/blob/b69de56fac8c2b6f8fd27f2eca01dcda8e0a4221/pkgs/by-name/gn/gnome-settings-daemon/add-gnome-session-ctl-option.patch#L35
