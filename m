From: "ajgon" <ajgon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whatsie: init at 4.15.5
Date: Sun, 11 Aug 2024 14:57:30 +0000
Message-ID: <333700.rc1713003533@nixpkgs.nixlore.dev>
In-Reply-To: <333700.rc1712765402@nixpkgs.nixlore.dev>
References: <333700@nixpkgs.nixlore.dev> <333700.rc1712765402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333700#discussion_r1713003533
X-GitHub-Login: ajgon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whatsie/package.nix b/pkgs/by-name/wh/whatsie/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    libxcb
> +    qt5.qtwebengine
> +  ];
> +  nativeBuildInputs = [
> +    qt5.wrapQtAppsHook
> +    qt5.qmake
> +  ];
> +

`strictDeps = true` fails with `> Project ERROR: Could not find feature webengine-spellchecker.` - which is interesting, because it's the same error I get if I don't include `qt5.qtwebengine`. But despite of including either `qt5.qtwebengine` or `qt5.full` - build with `strictDeps = true` fails.
