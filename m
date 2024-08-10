From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whatsie: init at 4.15.5
Date: Sat, 10 Aug 2024 22:07:16 +0000
Message-ID: <333700.rc1712765402@nixpkgs.nixlore.dev>
In-Reply-To: <333700.patch.5889366f368e@nixpkgs.nixlore.dev>
References: <333700@nixpkgs.nixlore.dev> <333700.patch.5889366f368e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333700#discussion_r1712765402
X-GitHub-Login: AndersonTorres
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

Please test if you can compile this package with this stricter setting:

```suggestion

  strictDeps = true;

```

If it fails, explicitly set as false.

Roughly speaking, this setting enables some stricter flags that are helpful for cross compilation and a better separation of the multiple phases of building.
