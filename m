From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: use makeShellWrapper instead to wrap program to support command line options
Date: Sun, 07 Apr 2024 05:34:14 +0000
Message-ID: <300443.rc1554819498@nixpkgs.nixlore.dev>
In-Reply-To: <300443.rc1553466932@nixpkgs.nixlore.dev>
References: <300443@nixpkgs.nixlore.dev> <300443.rc1553466932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300443#discussion_r1554819498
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

Okay, after testing several times, it looks like the actually effective solution would be adding the following line:
> --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH" \

To `makeShellWrapper` (`$GSETTINGS_SCHEMAS_PATH` comes with `gtk3` package). It will provide the necessary schema files. 

But it's kind of weird. Shouldn't `gappsWrapperArgs[@]` already include `XDG_DATA_DIRS` (See https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh#L23)? So I have tried to print out `gappsWrapperArgs[@]`, then the result is surprising:
> --prefix GIO_EXTRA_MODULES : /nix/store/4w42z3xzhsr0zxqy9w3mag42n73n1xwz-dconf-0.40.0-lib/lib/gio/modules --prefix GIO_EXTRA_MODULES : /nix/store/4w42z3xzhsr0zxqy9w3mag42n73n1xwz-dconf-0.40.0-lib/lib/gio/modules

It does not include any `XDG_DATA_DIRS` arguments.

That's seems to be why we don't have a working gtk file chooser (even we introduce `gappsWrapperArgs`, tested in [history commits](https://github.com/pokon548/nixpkgs/commit/9465eb936144e1485887b75d4121524b91df5b71)). In short, `gappsWrapperArgs` does not include `XDG_DATA_DIRS` if we refer it in `makeShellWrapper`, then the schema is missing if your env does not *implicitly* introduce `XDG_DATA_DIRS`.

However, I am not really familiar to how `wrapGAppsHook` works in this situation. Will try to investigate if I have some time. For now, I would like to leave the workaround here as-is.
