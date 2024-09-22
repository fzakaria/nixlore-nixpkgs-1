From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: add commandLineArgs
Date: Sun, 22 Sep 2024 09:08:03 +0000
Message-ID: <341140.rc1770286155@nixpkgs.nixlore.dev>
In-Reply-To: <341140.patch.9784dc0a1d39@nixpkgs.nixlore.dev>
References: <341140@nixpkgs.nixlore.dev> <341140.patch.9784dc0a1d39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341140#discussion_r1770286155
X-GitHub-Login: Aleksanaa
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

Have you tried with empty `commandLineArgs`?
