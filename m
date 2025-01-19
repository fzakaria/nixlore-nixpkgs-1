From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hawkthorne-journey: init at 1.1.0
Date: Sun, 19 Jan 2025 17:18:24 +0000
Message-ID: <374513.rc1921597383@nixpkgs.nixlore.dev>
In-Reply-To: <374513.patch.c7c6b372e94e@nixpkgs.nixlore.dev>
References: <374513@nixpkgs.nixlore.dev> <374513.patch.c7c6b372e94e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374513#discussion_r1921597383
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hawkthorne-journey/package.nix b/pkgs/by-name/ha/hawkthorne-journey/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    cp hawkthorne.love $out/share/games/hawkthorne/
> +
> +    mkdir -p $out/bin
> +    makeWrapper ${love}/bin/love $out/bin/hawkthorne \
> +      --add-flags "$out/share/games/hawkthorne/hawkthorne.love"
> +
> +    mkdir -p $out/share/applications
> +    cp ${finalAttrs.desktopItem}/share/applications/* $out/share/applications/

Please use copyDesktopItems
