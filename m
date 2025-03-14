From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doom64ex-minus: init at 1
Date: Fri, 14 Mar 2025 22:06:52 +0000
Message-ID: <303690.rc1996345955@nixpkgs.nixlore.dev>
In-Reply-To: <303690.r2686881372@nixpkgs.nixlore.dev>
References: <303690@nixpkgs.nixlore.dev> <303690.r2686881372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303690#discussion_r1996345955
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doom64ex-plus/package.nix b/pkgs/by-name/do/doom64ex-plus/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    fluidsynth
> +    libpng
> +    sdl3
> +    zlib
> +  ];

Please specify the `libGL` dependency explicitly. (Currently, `sdl3` propagates it so it's working but this will likely be changed soon.)
```suggestion
    libGL
  ];
```
