From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lenmus: fix build
Date: Tue, 22 Oct 2024 15:56:48 +0000
Message-ID: <350490.rc1810999215@nixpkgs.nixlore.dev>
In-Reply-To: <350490.rc1810924376@nixpkgs.nixlore.dev>
References: <350490@nixpkgs.nixlore.dev> <350490.rc1810924376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350490#discussion_r1810999215
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lenmus/package.nix b/pkgs/by-name/le/lenmus/package.nix
> @@ -1,37 +1,42 @@
> [...]
> +  openlilylib-fonts,
>  }:
>  
>  let
>    inherit (darwin.apple_sdk.frameworks) Cocoa;
>  in
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {

https://github.com/NixOS/nixpkgs/pull/336221

I'm not sure if nixpkgs suggest using finalAttrs. But that's what most packages do.
