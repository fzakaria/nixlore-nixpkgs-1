From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glfw: 3.3.10 -> 3.4
Date: Wed, 17 Apr 2024 20:48:19 +0000
Message-ID: <293296.rc1569526581@nixpkgs.nixlore.dev>
In-Reply-To: <293296.patch.c857877a3a22@nixpkgs.nixlore.dev>
References: <293296@nixpkgs.nixlore.dev> <293296.patch.c857877a3a22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293296#discussion_r1569526581
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glfw/3.x.nix b/pkgs/development/libraries/glfw/3.x.nix
> @@ -29,16 +29,18 @@ stdenv.mkDerivation rec {
>  
>    buildInputs =
>      lib.optionals stdenv.isDarwin [ Carbon Cocoa Kernel ]
> -    ++ lib.optionals (stdenv.isLinux && waylandSupport) [ wayland wayland-protocols libxkbcommon ]
> +    ++ lib.optionals (stdenv.isLinux && waylandSupport) [ wayland wayland-scanner wayland-protocols libxkbcommon ]

wayland-scanner belongs into nativeBuildInputs
