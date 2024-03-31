From: "ri-char" <ri-char@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: use makeShellWrapper instead to wrap program to support command line options
Date: Sun, 31 Mar 2024 09:09:56 +0000
Message-ID: <300443.rc1545585424@nixpkgs.nixlore.dev>
In-Reply-To: <300443.patch.ab64efadc679@nixpkgs.nixlore.dev>
References: <300443@nixpkgs.nixlore.dev> <300443.patch.ab64efadc679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300443#discussion_r1545585424
X-GitHub-Login: ri-char
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/qq/default.nix b/pkgs/applications/networking/instant-messengers/qq/default.nix
> @@ -77,7 +78,7 @@ stdenv.mkDerivation {
>        --replace "/usr/share" "$out/share"
>      makeWrapper $out/opt/QQ/qq $out/bin/qq \
>        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libGL ]}" \
> -      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
> +      --add-flags "${customArgs}"

Maybe it is better to follow `NIXOS_OZONE_WL` variable and provide a customArgs option at the same time.
Reference to [scripts in VSCode](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/editors/vscode/generic.nix#L212).
