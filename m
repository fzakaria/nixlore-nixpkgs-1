From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doom64ex-minus: init at 1
Date: Fri, 14 Mar 2025 22:31:19 +0000
Message-ID: <303690.rc1996374023@nixpkgs.nixlore.dev>
In-Reply-To: <303690.rc1996319704@nixpkgs.nixlore.dev>
References: <303690@nixpkgs.nixlore.dev> <303690.rc1996319704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303690#discussion_r1996374023
X-GitHub-Login: keenanweaver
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

As in it should be elsewhere or what's the motivation for it? I've always seen man page installs in postInstall, and I think the general rule-of-thumb is to include man pages in packages if they're available.
