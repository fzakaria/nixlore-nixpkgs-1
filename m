From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: support cross compilation
Date: Thu, 26 Sep 2024 21:43:14 +0000
Message-ID: <342669.rc1777764374@nixpkgs.nixlore.dev>
In-Reply-To: <342669.rc1777430671@nixpkgs.nixlore.dev>
References: <342669@nixpkgs.nixlore.dev> <342669.rc1777430671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342669#discussion_r1777764374
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xdg-desktop-portal/default.nix b/pkgs/development/libraries/xdg-desktop-portal/default.nix
> @@ -117,8 +123,12 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.mesonEnable "systemd" enableSystemd)
>    ] ++ lib.optionals (!enableGeoLocation) [
>      "-Dgeoclue=disabled"
> +  ] ++ lib.optionals (!finalAttrs.finalPackage.doCheck) [
> +    "-Dpytest=disabled"
>    ];
>  
> +  strictDeps = true;

https://github.com/NixOS/nixpkgs/pull/344743
