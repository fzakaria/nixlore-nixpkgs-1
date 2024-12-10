From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatsie: Add desktop entry and install icons
Date: Tue, 10 Dec 2024 21:52:28 +0000
Message-ID: <363929.rc1878917083@nixpkgs.nixlore.dev>
In-Reply-To: <363929.patch.a264d75d5c08@nixpkgs.nixlore.dev>
References: <363929@nixpkgs.nixlore.dev> <363929.patch.a264d75d5c08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363929#discussion_r1878917083
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whatsie/package.nix b/pkgs/by-name/wh/whatsie/package.nix
> @@ -2,12 +2,13 @@
> [...]
> +  makeDesktopItem,
>    libX11,
>    libxcb,
>    qt5,
>  }:
>  
> -stdenv.mkDerivation (finalAttrs: {
> +stdenv.mkDerivation (finalAttrs: rec {

When you have `finalAttrs` the `rec` keyword can (and should) be removed. Access the attribute you want with `finalAttrs.myAttr` instead of `myAttrs`.
