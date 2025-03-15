From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doom64ex-minus: init at 1
Date: Sat, 15 Mar 2025 07:30:24 +0000
Message-ID: <303690.rc1996630278@nixpkgs.nixlore.dev>
In-Reply-To: <303690.rc1996309806@nixpkgs.nixlore.dev>
References: <303690@nixpkgs.nixlore.dev> <303690.rc1996309806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303690#discussion_r1996630278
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

You should be able to pass it via `buildFlags` (see my comment below) with `-DDOOM_UNIX_SYSTEM_DATADIR="$(out)/share/doom64ex-plus"`. If you still have problems let me know and I'll try it myself.
