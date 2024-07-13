From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-web: init at 0.9.5
Date: Sat, 13 Jul 2024 01:03:57 +0000
Message-ID: <325824.rc1676606926@nixpkgs.nixlore.dev>
In-Reply-To: <325824.rc1675987514@nixpkgs.nixlore.dev>
References: <325824@nixpkgs.nixlore.dev> <325824.rc1675987514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325824#discussion_r1676606926
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-web/package.nix b/pkgs/by-name/en/ente-web/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    yarnConfigHook
> +    yarnBuildHook
> +    nodejs
> +  ];
> +
> +  env = lib.optionals (extraBuildEnv != null) extraBuildEnv;
> +  # { NEXT_PUBLIC_ENTE_ENDPOINT = publicEndpoint; };
> +  # env = lib.optionals (albumsEndpoint != null) { NEXT_PUBLIC_ENTE_ALBUMS_ENDPOINT = albumsEndpoint; };

I'm still working this out, that's why I marked the PR as WIP. It seems the build accepts more env vars and the build procces does different things depending on which of those are set. The defaults behaviour is when nothing is set, so I think it makes sense to make the whole env default to not being set.
