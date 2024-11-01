From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: fix build failure because of wrong icon path
Date: Fri, 01 Nov 2024 10:25:39 +0000
Message-ID: <352749.rc1825674252@nixpkgs.nixlore.dev>
In-Reply-To: <352749.rc1825668807@nixpkgs.nixlore.dev>
References: <352749@nixpkgs.nixlore.dev> <352749.rc1825668807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352749#discussion_r1825674252
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
> @@ -78,7 +78,7 @@ flutter324.buildFlutterApplication rec {
>    ];
>  
>    postInstall = ''
> -    FAV=$out/app/data/flutter_assets/assets/icons/auth-icon.png
> +    FAV=$out/app/ente-auth/data/flutter_assets/assets/icons/auth-icon.png
>      ICO=$out/share/icons
>  
>      install -D $FAV $ICO/ente-auth.png

I'm saying the following should be removed. share/pixmaps is stipulated by the freedesktop specification, and this path does not need to specify the size. I don't think zooming with imagemagick is a good way.

Also remove `imagemagick` from `nativeBuildInputs` and function formal.
