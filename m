From: "running-grass" <running-grass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: add commandLineArgs
Date: Mon, 23 Sep 2024 02:09:24 +0000
Message-ID: <341140.rc1770716230@nixpkgs.nixlore.dev>
In-Reply-To: <341140.rc1770286155@nixpkgs.nixlore.dev>
References: <341140@nixpkgs.nixlore.dev> <341140.rc1770286155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341140#discussion_r1770716230
X-GitHub-Login: running-grass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
> @@ -17,7 +17,8 @@ in appimageTools.wrapType2 {
>    extraInstallCommands = ''
>      source "${makeWrapper}/nix-support/setup-hook"
>      wrapProgram $out/bin/${pname} \
> -      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
> +      --add-flags ${lib.escapeShellArg commandLineArgs}

@Aleksanaa 

I've tried it, it looks like this below:

```bash
#! /nix/store/izpf49b74i15pcr9708s3xdwyqs4jxwl-bash-5.2p32/bin/bash -e
exec -a "$0" "/nix/store/8b47mww94ggxy5nh4zznzw106bs90s6h-anytype-0.42.8/bin/.anytype-wrapped"  ${NIXOS_OZONE_WL:+${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}  "$@" 
```

if I use ` commandLineArgs = "--enable-wayland-ime"; `, it looks like:
```bash
#! /nix/store/izpf49b74i15pcr9708s3xdwyqs4jxwl-bash-5.2p32/bin/bash -e
exec -a "$0" "/nix/store/3n3vj94sj43h6ykg7wrmawy9cz0bmsp9-anytype-0.42.8/bin/.anytype-wrapped"  ${NIXOS_OZONE_WL:+${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}} --enable-wayland-ime "$@" 
```
