From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mate.libmateweather: build against libsoup_3
Date: Tue, 15 Apr 2025 10:42:25 +0000
Message-ID: <398828.rc2044232169@nixpkgs.nixlore.dev>
In-Reply-To: <398828.patch.14133797f571@nixpkgs.nixlore.dev>
References: <398828@nixpkgs.nixlore.dev> <398828.patch.14133797f571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398828#discussion_r2044232169
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/mate/libmateweather/default.nix b/pkgs/desktops/mate/libmateweather/default.nix
> @@ -22,17 +24,24 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  strictDeps = true;
> +  patches = [
> +    # https://github.com/mate-desktop/libmateweather/pull/133
> +    ./libsoup_3_support.patch
> +  ];
> +
> +  strictDeps = false;

Do you have the error that requires this?
