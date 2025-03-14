From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doom64ex-minus: init at 1
Date: Fri, 14 Mar 2025 21:28:00 +0000
Message-ID: <303690.rc1996309806@nixpkgs.nixlore.dev>
In-Reply-To: <303690.r2686881372@nixpkgs.nixlore.dev>
References: <303690@nixpkgs.nixlore.dev> <303690.r2686881372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303690#discussion_r1996309806
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doom64ex-plus/package.nix b/pkgs/by-name/do/doom64ex-plus/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +      categories = [ "Game" ];
> +    })
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm644 -t $out/share/icons/hicolor/256x256/apps $src/src/engine/doom64ex-plus.png
> +    install -Dm444 -t $out/bin $src/doom64ex-plus.wad $src/doomsnd.sf2

These files shouldn't be in `bin` – this will cause them to be added to the `PATH` variable when the package is installed. I think you can put them in `$out/share/doom64ex-plus` and then point `DOOM_UNIX_SYSTEM_DATADIR` to this directory.
