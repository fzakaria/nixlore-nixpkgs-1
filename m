From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbox: init at 4.46.3
Date: Wed, 10 Jan 2024 20:29:14 +0000
Message-ID: <267064.rc1447933174@nixpkgs.nixlore.dev>
In-Reply-To: <267064.rc1438919558@nixpkgs.nixlore.dev>
References: <267064@nixpkgs.nixlore.dev> <267064.rc1438919558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267064#discussion_r1447933174
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitbox/default.nix b/pkgs/applications/blockchains/bitbox/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    ./desktop.patch
> +    ./genassets.patch
> +  ];
> +
> +  dontConfigure = true;
> +
> +  buildPhase = ''
> +    ln -s ${web} frontends/web/build

yes and you can still do that if you add web as a passthru and use that here, that would allow usesers to override the web derivation, to for example change the version. If you need a example of what I mean look at the alice-lg package
