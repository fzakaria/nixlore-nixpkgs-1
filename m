From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obsidian: fix wayland support
Date: Sun, 25 Feb 2024 17:11:14 +0000
Message-ID: <284971.rc1501861117@nixpkgs.nixlore.dev>
In-Reply-To: <284971.patch.70a1b11e20d6@nixpkgs.nixlore.dev>
References: <284971@nixpkgs.nixlore.dev> <284971.patch.70a1b11e20d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284971#discussion_r1501861117
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/obsidian/default.nix b/pkgs/applications/misc/obsidian/default.nix
> @@ -52,7 +56,8 @@ let
>        mkdir -p $out/bin
>        makeWrapper ${electron}/bin/electron $out/bin/obsidian \
>          --add-flags $out/share/obsidian/app.asar \
> -        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland}}"
> +        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland}}" \
> +        --prefix LD_LIBRARY_PATH : ${runtimeLibs}

```suggestion
        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libglvnd ]}
```
