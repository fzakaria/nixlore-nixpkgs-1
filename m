From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add xdg-desktop-portal-termfilechooser and associated module
Date: Sun, 04 Feb 2024 15:57:05 +0000
Message-ID: <277531.rc1477348580@nixpkgs.nixlore.dev>
In-Reply-To: <277531.patch.edd34bced4b7@nixpkgs.nixlore.dev>
References: <277531@nixpkgs.nixlore.dev> <277531.patch.edd34bced4b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277531#discussion_r1477348580
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    mesa
> +    systemd
> +    wayland
> +    wayland-protocols
> +  ];
> +
> +  mesonFlags = [
> +    (lib.mesonOption "sd-bus-provider" "libsystemd")

If you add `"--sysconfdir=/etc"`, you will be able to use `environment.etc` to set the configuration without overriding the service.
