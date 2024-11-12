From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cunicu: init at 0.5.53
Date: Tue, 12 Nov 2024 02:26:24 +0000
Message-ID: <354164.rc1837398627@nixpkgs.nixlore.dev>
In-Reply-To: <354164.rc1837398482@nixpkgs.nixlore.dev>
References: <354164@nixpkgs.nixlore.dev> <354164.rc1837398482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354164#discussion_r1837398627
X-GitHub-Login: Aleksanaa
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

Also below
