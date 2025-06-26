From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corteza: init at 2024.9.2
Date: Thu, 26 Jun 2025 03:08:00 +0000
Message-ID: <419513.rc2168007965@nixpkgs.nixlore.dev>
In-Reply-To: <419513.rc2166604327@nixpkgs.nixlore.dev>
References: <419513@nixpkgs.nixlore.dev> <419513.rc2166604327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419513#discussion_r2168007965
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corteza/package.nix b/pkgs/by-name/co/corteza/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +    corteza-webapp
> +  ];
> +  sourceRoot = ".";
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    cp --no-preserve=mode -r ${corteza-server.name} dist

I think we should use symlinkJoin instead.  I'll take a look at this.
