From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doom64ex-minus: init at 1
Date: Sat, 15 Mar 2025 07:08:36 +0000
Message-ID: <303690.rc1996625662@nixpkgs.nixlore.dev>
In-Reply-To: <303690.rc1996319704@nixpkgs.nixlore.dev>
References: <303690@nixpkgs.nixlore.dev> <303690.rc1996319704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303690#discussion_r1996625662
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doom64ex-plus/package.nix b/pkgs/by-name/do/doom64ex-plus/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    install -Dm644 -t $out/share/icons/hicolor/256x256/apps $src/src/engine/doom64ex-plus.png
> +    install -Dm444 -t $out/bin $src/doom64ex-plus.wad $src/doomsnd.sf2
> +    install -Dm755 -t $out/bin DOOM64EX-Plus
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''
> +    installManPage $src/doom64ex-plus.6

> As in it should be elsewhere or what's the motivation for it?

Sorry, I should've been more precise. I meant why it is here instead of the `installPhase`.

> I've always seen man page installs in postInstall.

Hmm, now that you mention it I found this pattern in some places. I don't really see any reason to do that and it seems to be done more often in the `installPhase` – my very rough grepping got 16 hits for `installManPage` in `postInstall` when `installPhase` is present vs. 144 in `installPhase`.
