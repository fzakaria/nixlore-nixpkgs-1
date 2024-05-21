From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ride: add darwin support
Date: Tue, 21 May 2024 14:15:03 +0000
Message-ID: <313397.rc1608414117@nixpkgs.nixlore.dev>
In-Reply-To: <313397.patch.9be52e31b7d3@nixpkgs.nixlore.dev>
References: <313397@nixpkgs.nixlore.dev> <313397.patch.9be52e31b7d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313397#discussion_r1608414117
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ride/package.nix b/pkgs/by-name/ri/ride/package.nix
> @@ -109,12 +124,20 @@ buildNpmPackage rec {
> [...]
>  
> -    mkdir -p $out/share/ride
> -    cp -r locales resources{,.pak} $out/share/ride
> -    makeWrapper ${lib.getExe electron} $out/bin/ride \
> -      --add-flags $out/share/ride/resources/app.asar \
> -      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
> -      --inherit-argv0
> +    ${lib.optionalString (!stdenv.isDarwin) ''

```suggestion
  '' + lib.optionalString (!stdenv.isDarwin) ''
```
that's easier than string interpolation inside strings
