From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] niri: refactor & cleanup
Date: Tue, 08 Oct 2024 15:37:10 +0000
Message-ID: <347232.rc1792109570@nixpkgs.nixlore.dev>
In-Reply-To: <347232.patch.9b12b9803339@nixpkgs.nixlore.dev>
References: <347232@nixpkgs.nixlore.dev> <347232.patch.9b12b9803339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347232#discussion_r1792109570
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
> @@ -38,56 +47,76 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  postInstall =
> +    ''
> +      install -Dm0644 resources/niri.desktop -t $out/share/wayland-sessions
> +    ''
> +    + lib.optionalString withSystemd ''
> +      install -Dm0755 resources/niri-session -t $out/bin
> +      install -Dm0644 resources/niri{-shutdown.target,.service} -t $out/share/systemd/user
> +      install -Dm0644 resources/niri-portals.conf -t $out/share/xdg-desktop-portal

Is xdg-desktop-portal inherently tied to systemd? I mean, NixOS *is* a systemd distro, so it's a very esoteric setup to ever use this package on non-NixOS with non-systemd init system, with xdg desktop portals. but afaik nixpkgs is meant to in general accomodate non-systemd init systems. wouldn't this include xdg-desktop-portal support? or are xdg-desktop-portals actually just inherently systemd-based such that those setups have little use for this file?
