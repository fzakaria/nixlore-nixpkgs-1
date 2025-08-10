From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comaps: init at 2025.08.13-8
Date: Sun, 10 Aug 2025 19:40:53 +0000
Message-ID: <419820.rc2265414662@nixpkgs.nixlore.dev>
In-Reply-To: <419820.patch.8852657baec9@nixpkgs.nixlore.dev>
References: <419820@nixpkgs.nixlore.dev> <419820.patch.8852657baec9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419820#discussion_r2265414662
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comaps/package.nix b/pkgs/by-name/co/comaps/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    libXinerama
> +    libXcursor
> +  ];
> +
> +  postInstall = ''
> +    install -Dm644 ${worldMap} $out/share/comaps/data/World.mwm
> +    install -Dm644 ${worldCoasts} $out/share/comaps/data/WorldCoasts.mwm
> +    mv $out/bin/CoMaps $out/bin/comaps

We should not alter the names of installed binaries
