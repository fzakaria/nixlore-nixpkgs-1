From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] expo-orbit: init at 2.0.4
Date: Thu, 05 Jun 2025 06:30:45 +0000
Message-ID: <413657.rc2128055174@nixpkgs.nixlore.dev>
In-Reply-To: <413657.patch.f85ca20785a6@nixpkgs.nixlore.dev>
References: <413657@nixpkgs.nixlore.dev> <413657.patch.f85ca20785a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413657#discussion_r2128055174
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/expo-orbit/package.nix b/pkgs/by-name/ex/expo-orbit/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +      mv usr/lib/expo-orbit $out/share/
> +
> +      ln -s $out/share/expo-orbit/expo-orbit $out/bin/
> +
> +      wrapProgram $out/bin/expo-orbit \
> +        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--enable-features=UseOzonePlatform --ozone-platform=wayland --enable-wayland-ime=true}}"
> +
> +      sed -i "s|Exec.*$|Exec=$out/bin/expo-orbit %U|" $out/share/applications/expo-orbit.desktop

```suggestion
      sed -i "s|Exec.*$|Exec=expo-orbit %U|" $out/share/applications/expo-orbit.desktop
```
#308324
