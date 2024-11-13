From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cunicu: init at 0.5.53
Date: Wed, 13 Nov 2024 17:49:05 +0000
Message-ID: <354164.rc1840921267@nixpkgs.nixlore.dev>
In-Reply-To: <354164.rc1837398482@nixpkgs.nixlore.dev>
References: <354164@nixpkgs.nixlore.dev> <354164.rc1837398482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354164#discussion_r1840921267
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cunicu/package.nix b/pkgs/by-name/cu/cunicu/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  ];
> +
> +  preBuild = ''
> +    go generate ./...
> +  '';
> +
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    cunicu docs --with-frontmatter

Thanks, fixed in f8e76a836715
