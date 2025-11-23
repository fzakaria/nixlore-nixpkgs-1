From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beekeeper-studio: 5.3.4 -> 5.5.3, add darwin support
Date: Sun, 23 Nov 2025 01:40:30 +0000
Message-ID: <416866.rc2553692052@nixpkgs.nixlore.dev>
In-Reply-To: <416866.patch.a97bbb6fe092@nixpkgs.nixlore.dev>
References: <416866@nixpkgs.nixlore.dev> <416866.patch.a97bbb6fe092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416866#discussion_r2553692052
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beekeeper-studio/package.nix b/pkgs/by-name/be/beekeeper-studio/package.nix
> @@ -86,23 +95,42 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    cp -r usr $out
> -    substituteInPlace $out/share/applications/beekeeper-studio.desktop \
> -      --replace-fail '"/opt/Beekeeper Studio/beekeeper-studio"' "beekeeper-studio"
> -    mkdir -p $out/opt $out/bin
> -    cp -r opt/"Beekeeper Studio" $out/opt/beekeeper-studio
> -    makeWrapper $out/opt/beekeeper-studio/beekeeper-studio-bin $out/bin/beekeeper-studio \
> -      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
> +    ${lib.optionalString stdenvNoCC.hostPlatform.isLinux ''

```suggestion
  ''
  + lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
```
we can dedent that easily
