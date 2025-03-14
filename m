From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doom64ex-minus: init at 1
Date: Fri, 14 Mar 2025 22:31:14 +0000
Message-ID: <303690.rc1996373976@nixpkgs.nixlore.dev>
In-Reply-To: <303690.rc1996309806@nixpkgs.nixlore.dev>
References: <303690@nixpkgs.nixlore.dev> <303690.rc1996309806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303690#discussion_r1996373976
X-GitHub-Login: keenanweaver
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

Setting `DOOM_UNIX_SYSTEM_DATADIR` has never worked for me in this package, either `cmakeFlags` or `NIX_CFLAGS_COMPILE`. I've found the only way I've gotten it to work is leaving them in bin. If someone else can get this working, I'm all ears.
