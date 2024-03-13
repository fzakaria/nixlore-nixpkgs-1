From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazecor: add wayland support
Date: Wed, 13 Mar 2024 21:49:07 +0000
Message-ID: <295447.rc1523956093@nixpkgs.nixlore.dev>
In-Reply-To: <295447.patch.8d00345f2b76@nixpkgs.nixlore.dev>
References: <295447@nixpkgs.nixlore.dev> <295447.patch.8d00345f2b76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295447#discussion_r1523956093
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bazecor/default.nix b/pkgs/applications/misc/bazecor/default.nix
> @@ -40,9 +40,14 @@ in appimageTools.wrapType2 {
> [...]
> +    # Bazecor with wayland crashes on startup. Disable wayland flags by default
> +    # https://github.com/Dygmalab/Bazecor/issues/683
> +    ${if enableWayland then ''
> +      source "${makeWrapper}/nix-support/setup-hook"
> +      wrapProgram "$out/bin/${pname}" \
> +         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations}}"
> +    '' else
> +      ""}

Could use [`lib.optionalString`](https://noogle.dev/f/lib/optionalString) here.
