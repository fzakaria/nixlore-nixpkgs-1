From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obsidian: fix wayland support
Date: Tue, 30 Jan 2024 11:19:22 +0000
Message-ID: <284971.rc1471041516@nixpkgs.nixlore.dev>
In-Reply-To: <284971.patch.70a1b11e20d6@nixpkgs.nixlore.dev>
References: <284971@nixpkgs.nixlore.dev> <284971.patch.70a1b11e20d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284971#discussion_r1471041516
X-GitHub-Login: zaninime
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

I'm not sure this is needed. I see vscode, chrome, etc. do it, too, however this misses the "single responsibility" concept. Wouldn't potentially all packages benefit from such an abstraction?
