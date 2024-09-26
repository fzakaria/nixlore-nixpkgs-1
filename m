From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flclash: init at 0.8.62
Date: Thu, 26 Sep 2024 13:59:46 +0000
Message-ID: <344492.rc1777137747@nixpkgs.nixlore.dev>
In-Reply-To: <344492.patch.4ba3432c65c7@nixpkgs.nixlore.dev>
References: <344492@nixpkgs.nixlore.dev> <344492.patch.4ba3432c65c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344492#discussion_r1777137747
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flclash/package.nix b/pkgs/by-name/fl/flclash/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    install -Dm0644 ${desktopItem}/share/applications/FlClash.desktop $out/share/applications/FlClash.desktop
> +    install -Dm0644 ${src}/assets/images/icon.png $out/share/pixmaps/FlClash.png
> +  '';
> +
> +  fixupPhase = ''
> +    runHook preFixup
> +    wrapProgram $out/bin/FlClash \
> +    --prefix LD_LIBRARY_PATH : "$out/app/lib"

Could we try to patch the source to point the library to the correct path instead of using wrapProgram because we are building from source?
