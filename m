From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disnix-web-service: rename from DisnixWebService
Date: Sun, 27 Oct 2024 19:36:37 +0000
Message-ID: <320264.rc1818167124@nixpkgs.nixlore.dev>
In-Reply-To: <320264.rc1818160355@nixpkgs.nixlore.dev>
References: <320264@nixpkgs.nixlore.dev> <320264.rc1818160355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320264#discussion_r1818167124
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/disnix-web-service/package.nix b/pkgs/by-name/di/disnix-web-service/package.nix
> @@ -27,8 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    env = {
> -    PREFIX = "\${env.out}";
> -    AXIS2_LIB = "${axis2}/lib";
> +    PREFIX = placeholder "out";
> +    AXIS2_LIB = "${axis2}/webapps/axis2/WEB-INF/lib";

It broke due to an axis2 update, I think, and I forgot the sed.
