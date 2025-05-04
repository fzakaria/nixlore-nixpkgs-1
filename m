From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bluebubbles: init at 1.15.4
Date: Sun, 04 May 2025 22:08:13 +0000
Message-ID: <404147.rc2072725370@nixpkgs.nixlore.dev>
In-Reply-To: <404147.rc2072714950@nixpkgs.nixlore.dev>
References: <404147@nixpkgs.nixlore.dev> <404147.rc2072714950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404147#discussion_r2072725370
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluebubbles/package.nix b/pkgs/by-name/bl/bluebubbles/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    libayatana-appindicator
> +    jdk
> +    mpv
> +  ];
> +
> +  preBuild = ''
> +    # replace with custom .env
> +    echo 'TENOR_API_KEY=AIzaSyAQwUlgo8sF5FBuIiampkfzaGgVPMglcGk' > .env

@zacharyweiss Other derivations do similar things (storing tokens within the derivation), so it should be allowed - here's `telegram-desktop` as an example: https://github.com/NixOS/nixpkgs/blob/5aad0bbbacdb3138a326884ae581b9affef386ac/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix#L126-L127.
