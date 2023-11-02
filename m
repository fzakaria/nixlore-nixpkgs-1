From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blockbench: Make compatible with NIXOS_OZONE_WL
Date: Thu, 02 Nov 2023 03:22:46 +0000
Message-ID: <264654.rc1379547667@nixpkgs.nixlore.dev>
In-Reply-To: <264654.patch.44da99477968@nixpkgs.nixlore.dev>
References: <264654@nixpkgs.nixlore.dev> <264654.patch.44da99477968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264654#discussion_r1379547667
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/blockbench-electron/default.nix b/pkgs/applications/graphics/blockbench-electron/default.nix
> @@ -34,6 +34,7 @@ stdenv.mkDerivation rec {
>  
>    postFixup = ''
>      makeWrapper ${electron_25}/bin/electron $out/bin/${pname} \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--enable-features=UseOzonePlatform --ozone-platform=wayland}}" \

```suggestion
      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
```
