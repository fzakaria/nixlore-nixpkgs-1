From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] expo-orbit: init at 2.0.4
Date: Fri, 06 Jun 2025 13:58:54 +0000
Message-ID: <413657.rc2132255008@nixpkgs.nixlore.dev>
In-Reply-To: <413657.patch.f85ca20785a6@nixpkgs.nixlore.dev>
References: <413657@nixpkgs.nixlore.dev> <413657.patch.f85ca20785a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413657#discussion_r2132255008
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/expo-orbit/package.nix b/pkgs/by-name/ex/expo-orbit/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +      mv usr/lib/expo-orbit $out/share/
> +
> +      ln -s $out/share/expo-orbit/expo-orbit $out/bin/
> +
> +      wrapProgram $out/bin/expo-orbit \
> +        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--enable-features=UseOzonePlatform --ozone-platform=wayland --enable-wayland-ime=true}}"
> +
> +      sed -i "s|Exec.*$|Exec=expo-orbit %U|" $out/share/applications/expo-orbit.desktop

There's actually this cool tool called `desktop-file-edit` (available under `desktop-file-utils`) that can do this more easily than sed
```suggestion
      desktop-file-edit $out/share/applications/expo-orbit.desktop \
        --set-key=Exec --set-value="expo-orbit %U"
```
