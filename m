From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] niri: refactor & cleanup
Date: Tue, 08 Oct 2024 16:51:44 +0000
Message-ID: <347232.rc1792212396@nixpkgs.nixlore.dev>
In-Reply-To: <347232.rc1792131800@nixpkgs.nixlore.dev>
References: <347232@nixpkgs.nixlore.dev> <347232.rc1792131800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347232#discussion_r1792212396
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
> @@ -38,56 +47,76 @@ rustPlatform.buildRustPackage rec {
> [...]
> +      mesa # For libgbm
> +      pango
> +      seatd
> +      wayland # For libwayland-client
> +    ]
> +    ++ lib.optional (withDbus || withScreencastSupport || withSystemd) dbus
> +    ++ lib.optional withScreencastSupport pipewire
> +    ++ lib.optional withSystemd systemd; # Also includes libudev

*Systemd's* libudev is, but yeah we need something when we're not building with that. `eudev` is the alternative AFAIK
