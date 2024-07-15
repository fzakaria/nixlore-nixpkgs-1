From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arma3-unix-launcher: init at 413
Date: Mon, 15 Jul 2024 20:31:47 +0000
Message-ID: <324452.rc1678356623@nixpkgs.nixlore.dev>
In-Reply-To: <324452.rc1678325902@nixpkgs.nixlore.dev>
References: <324452@nixpkgs.nixlore.dev> <324452.rc1678325902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324452#discussion_r1678356623
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arma3-unix-launcher/package.nix b/pkgs/by-name/ar/arma3-unix-launcher/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    qt5.qtbase
> +    qt5.qtsvg
> +  ];
> +
> +  cmakeFlags = [ "-Wno-dev" ] ++ lib.optional buildDayZLauncher [ "-DBUILD_DAYZ_LAUNCHER=ON" ];

actually since we have `lib.cmakeBool`, the latter could also be `lib.cmakeBool "BUILD_DAYZ_LAUNCHER" buildDayZLauncher`
