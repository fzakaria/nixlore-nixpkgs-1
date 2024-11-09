From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stardust-xr-server: 0.44.1 -> 0.45.1
Date: Sat, 09 Nov 2024 10:10:53 +0000
Message-ID: <354643.rc1835333227@nixpkgs.nixlore.dev>
In-Reply-To: <354643.patch.6b61d3823f04@nixpkgs.nixlore.dev>
References: <354643@nixpkgs.nixlore.dev> <354643.patch.6b61d3823f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354643#discussion_r1835333227
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stardust-xr-server/package.nix b/pkgs/by-name/st/stardust-xr-server/package.nix
> @@ -34,28 +41,88 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    libXau
> +    libXdmcp
>      libxkbcommon
>      mesa
> -    openxr-loader
> -    xorg.libX11
> +    openxr-loader.dev
> +    xorg.libX11.dev

`.dev` isn't needed in mkDerivation inputs, as it is always included (if present)
