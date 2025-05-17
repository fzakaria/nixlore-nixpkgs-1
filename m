From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: add commandLineArgs for persistent flags
Date: Sat, 17 May 2025 21:16:18 +0000
Message-ID: <404989.rc2094211049@nixpkgs.nixlore.dev>
In-Reply-To: <404989.patch.4eb5ddb53dec@nixpkgs.nixlore.dev>
References: <404989@nixpkgs.nixlore.dev> <404989.patch.4eb5ddb53dec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404989#discussion_r2094211049
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
> @@ -211,7 +215,8 @@ stdenv.mkDerivation (finalAttrs: {
>      makeWrapper '${lib.getExe electron}' "$out/bin/signal-desktop" \
>        --add-flags "$out/share/signal-desktop/app.asar" \
>        --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
> -      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
> +      --add-flags ${lib.escapeShellArg commandLineArgs}

Wouldn't it make more sense to use `optionalString` to avoid adding an extra `--add-flags` when there's nothing to add?
