From: "AnnoyingRain5" <AnnoyingRain5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squawk-chat: init at 0.2.3
Date: Thu, 08 Feb 2024 06:17:27 +0000
Message-ID: <286873.rc1482457426@nixpkgs.nixlore.dev>
In-Reply-To: <286873.rc1481351962@nixpkgs.nixlore.dev>
References: <286873@nixpkgs.nixlore.dev> <286873.rc1481351962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286873#discussion_r1482457426
X-GitHub-Login: AnnoyingRain5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/squawk-chat/package.nix b/pkgs/by-name/sq/squawk-chat/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +      hash = "sha256-dPeB2DOJ22shgeV6UBXb6Kcswre4q3CRaWogLsLyl2U=";
> +    }).overrideAttrs (_: {
> +      GIT_CONFIG_COUNT = 1;
> +      GIT_CONFIG_KEY_0 = "url.https://git.macaw.me/.insteadOf";
> +      GIT_CONFIG_VALUE_0 = "gitea@git.macaw.me:";
> +    });
> +
> +  nativeBuildInputs = [ cmake boost libomemo-c pkg-config libsForQt5.wrapQtAppsHook imagemagick libsForQt5.kwallet libsForQt5.kio kconf ];

> Do all packages defined in `buildInputs` also have to be defined here?

All of those packages are required to build with kio and kwallet support, I could leave out kconf though, as it is a dependency of those other packages, but I feel it is better to explicitly declare dependencies like that, feel free to correct me though!
