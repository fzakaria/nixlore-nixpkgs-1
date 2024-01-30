From: "tschai-yim" <tschai-yim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obsidian: fix wayland support
Date: Tue, 30 Jan 2024 11:40:51 +0000
Message-ID: <284971.rc1471065015@nixpkgs.nixlore.dev>
In-Reply-To: <284971.rc1471041516@nixpkgs.nixlore.dev>
References: <284971@nixpkgs.nixlore.dev> <284971.rc1471041516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284971#discussion_r1471065015
X-GitHub-Login: tschai-yim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/obsidian/default.nix b/pkgs/applications/misc/obsidian/default.nix
> @@ -52,7 +57,9 @@ let
>        mkdir -p $out/bin
>        makeWrapper ${electron}/bin/electron $out/bin/obsidian \
>          --add-flags $out/share/obsidian/app.asar \
> -        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland}}"
> +        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland}}" \
> +        --add-flags ${lib.escapeShellArg commandLineArgs} \

Also found this kinda ugly. A global chromium argument setting would be nice, but for now I'll just look into creating my own wrapper and then I'll remove the commit.
