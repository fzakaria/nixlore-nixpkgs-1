From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] drawterm: migrate to by-name; add darwin platform
Date: Thu, 17 Apr 2025 07:45:03 +0000
Message-ID: <397996.rc2048423654@nixpkgs.nixlore.dev>
In-Reply-To: <397996.patch.aabb4c5b4167@nixpkgs.nixlore.dev>
References: <397996@nixpkgs.nixlore.dev> <397996.patch.aabb4c5b4167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397996#discussion_r2048423654
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/drawterm/package.nix b/pkgs/by-name/dr/drawterm/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    lib.optionals withWayland [
> +      pipewire
> +      wayland
> +      wayland-protocols
> +      libxkbcommon
> +      wlr-protocols
> +    ]
> +    ++ lib.optionals (!(withWayland || stdenv.hostPlatform.isDarwin)) [

I'd recommend

```
let
  inherit (stdenv.hostPlatform) isDarwin;
  withXorg = !(withWayland || isDarwin);
in
stdenv.mkDerivation
```
