From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] cubeb: update, modernize, remove lazy loading
Date: Sun, 25 May 2025 08:21:43 +0000
Message-ID: <410640.rc2106124722@nixpkgs.nixlore.dev>
In-Reply-To: <410640.rc2106038354@nixpkgs.nixlore.dev>
References: <410640@nixpkgs.nixlore.dev> <410640.rc2106038354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410640#discussion_r2106124722
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cubeb/package.nix b/pkgs/by-name/cu/cubeb/package.nix
> @@ -2,85 +2,80 @@
> [...]
>      cmake
>      pkg-config
>    ];
>  
> -  buildInputs = [ speexdsp ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) backendLibs;
> +  buildInputs =
> +    [ speexdsp ]
> +    ++ lib.optional alsaSupport alsa-lib

Done
