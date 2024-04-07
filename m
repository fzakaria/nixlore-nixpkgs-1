From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: use makeShellWrapper instead to wrap program to support command line options
Date: Sun, 07 Apr 2024 03:03:43 +0000
Message-ID: <300443.rc1554803296@nixpkgs.nixlore.dev>
In-Reply-To: <300443.rc1553466932@nixpkgs.nixlore.dev>
References: <300443@nixpkgs.nixlore.dev> <300443.rc1553466932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300443#discussion_r1554803296
X-GitHub-Login: pokon548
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

> You didn't add `wrapGAppsHook`, is `${gappsWrapperArgs[@]}` still there?

My bad, seems need to be removed.
From my testing, command line arguments will work out-of-box for `makeShellWrapper`, so there is no need to manually add that
