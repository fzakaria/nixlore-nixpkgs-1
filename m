From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squawk-chat: init at 0.2.3
Date: Sat, 17 Feb 2024 01:39:13 +0000
Message-ID: <286873.rc1493121738@nixpkgs.nixlore.dev>
In-Reply-To: <286873.patch.cfed7566fadf@nixpkgs.nixlore.dev>
References: <286873@nixpkgs.nixlore.dev> <286873.patch.cfed7566fadf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286873#discussion_r1493121738
X-GitHub-Login: raspher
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

That still does not make sense to me, but i've never worked with lib.optional. [NixPkgs wiki dependencies](https://nixos.org/manual/nixpkgs/stable/#ssec-stdenv-dependencies-overview)

`lib.optional` could be better explained in docs, but there are some examples on github [1](https://github.com/NixOS/nixpkgs/blob/7e1eefd42612868b2f01a22b0768910dbbf8eeb7/pkgs/tools/security/sirikali/default.nix#L47) [2](https://github.com/NixOS/nixpkgs/blob/7e1eefd42612868b2f01a22b0768910dbbf8eeb7/pkgs/applications/networking/remote/remmina/default.nix#L48) which show how it is used in such scenario.

I think more experienced dev than me should review this.
