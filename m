From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: use makeShellWrapper instead to wrap program to support command line options
Date: Sun, 07 Apr 2024 03:26:26 +0000
Message-ID: <300443.rc1554807540@nixpkgs.nixlore.dev>
In-Reply-To: <300443.rc1553466932@nixpkgs.nixlore.dev>
References: <300443@nixpkgs.nixlore.dev> <300443.rc1553466932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300443#discussion_r1554807540
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/qq/default.nix b/pkgs/applications/networking/instant-messengers/qq/default.nix
> @@ -77,7 +78,8 @@ stdenv.mkDerivation {
>        --replace "/usr/share" "$out/share"
>      makeWrapper $out/opt/QQ/qq $out/bin/qq \
>        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libGL ]}" \
> -      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \

Then you are editing nothing in this PR. `makeWrapper` and `makeShellWrapper` are the same thing.
