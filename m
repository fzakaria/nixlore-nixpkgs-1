From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetube: make compatible with NIXOS_OZONE_WL
Date: Thu, 16 Nov 2023 08:40:11 +0000
Message-ID: <264506.rc1395339552@nixpkgs.nixlore.dev>
In-Reply-To: <264506.patch.30ea3c7a6da7@nixpkgs.nixlore.dev>
References: <264506@nixpkgs.nixlore.dev> <264506.patch.30ea3c7a6da7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264506#discussion_r1395339552
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/freetube/default.nix b/pkgs/applications/video/freetube/default.nix
> @@ -39,6 +39,11 @@ stdenv.mkDerivation rec {
>    postFixup = ''
>      makeWrapper ${electron_22}/bin/electron $out/bin/${pname} \
>        --add-flags $out/share/${pname}/resources/app.asar
> +
> +    source "${makeWrapper}/nix-support/setup-hook"
> +    wrapProgram $out/bin/${pname} \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--enable-features=UseOzonePlatform --ozone-platform=wayland}}"
> +

```suggestion
    makeWrapper ${electron_22}/bin/electron $out/bin/${pname} \
      --add-flags $out/share/${pname}/resources/app.asar
      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--enable-features=UseOzonePlatform --ozone-platform=wayland}}"

```
Otherwise the program would be wrapped twice (?)
