From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zettlr: 3.2.0 -> 3.3.1 and make it possible to take commandLineArgs
Date: Wed, 04 Dec 2024 14:54:31 +0000
Message-ID: <357759.rc1869689785@nixpkgs.nixlore.dev>
In-Reply-To: <357759.patch.966d72d398fe@nixpkgs.nixlore.dev>
References: <357759@nixpkgs.nixlore.dev> <357759.patch.966d72d398fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357759#discussion_r1869689785
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zettlr/generic.nix b/pkgs/applications/misc/zettlr/generic.nix
> @@ -30,13 +34,18 @@ appimageTools.wrapType2 rec {
>  
>    extraInstallCommands = ''
>      wrapProgram $out/bin/zettlr \
> -      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime}}"
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime}}" \

Will be changed in https://github.com/NixOS/nixpkgs/pull/361341

```suggestion
      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
```
