From: "AnnoyingRain5" <AnnoyingRain5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squawk-chat: init at 0.2.3
Date: Sat, 17 Feb 2024 04:29:46 +0000
Message-ID: <286873.rc1493173618@nixpkgs.nixlore.dev>
In-Reply-To: <286873.rc1493121738@nixpkgs.nixlore.dev>
References: <286873@nixpkgs.nixlore.dev> <286873.rc1493121738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286873#discussion_r1493173618
X-GitHub-Login: AnnoyingRain5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/squawk-chat/package.nix b/pkgs/by-name/sq/squawk-chat/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    GIT_CONFIG_VALUE_0 = "gitea@git.macaw.me:";
> +  });
> +
> +  nativeBuildInputs = [ cmake boost libomemo-c pkg-config libsForQt5.wrapQtAppsHook imagemagick libsForQt5.kwallet libsForQt5.kio ];
> +  buildInputs = [ libsForQt5.qt5.qtbase lmdb qxmpp ]
> +    ++ lib.optional kwalletSupport libsForQt5.kwallet
> +    ++ lib.optional kioSupport libsForQt5.kio
> +    ++ lib.optional kconfSupport kconf;

I have switched from `lib.optional` to `lib.optionals` as shown in those examples
