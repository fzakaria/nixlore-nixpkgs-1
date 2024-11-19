From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apidog: init at 2.6.30
Date: Tue, 19 Nov 2024 22:27:50 +0000
Message-ID: <353724.rc1849134164@nixpkgs.nixlore.dev>
In-Reply-To: <353724.patch.dc3b3ca10ff9@nixpkgs.nixlore.dev>
References: <353724@nixpkgs.nixlore.dev> <353724.patch.dc3b3ca10ff9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353724#discussion_r1849134164
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apidog/package.nix b/pkgs/by-name/ap/apidog/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  extraInstallCommands = ''
> +    mv $out/bin/${name} $out/bin/${pname}
> +    source "${makeWrapper}/nix-support/setup-hook"
> +    wrapProgram $out/bin/${pname} \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --use-gl=desktop}}"
> +
> +    # Install desktop file if it exists

do we expect cases where the desktop file and logo are missing? just wondering about the considerations here
