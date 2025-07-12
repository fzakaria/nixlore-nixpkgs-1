From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackmagic-desktop-video: Add optional GUI and firmware components
Date: Sat, 12 Jul 2025 17:04:44 +0000
Message-ID: <424621.rc2202823717@nixpkgs.nixlore.dev>
In-Reply-To: <424621.patch.122c845450ad@nixpkgs.nixlore.dev>
References: <424621@nixpkgs.nixlore.dev> <424621.patch.122c845450ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424621#discussion_r2202823717
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blackmagic-desktop-video/package.nix b/pkgs/by-name/bl/blackmagic-desktop-video/package.nix
> @@ -8,17 +8,48 @@
> [...]
> +      fontconfig
> +      freetype
> +      glib
> +      libICE
> +      libXrender
> +      qt5.qtbase
> +    ];
> +  nativeBuildInputs = [ ] ++ lib.optionals desktopVideoGUI [ qt5.wrapQtAppsHook ];

```suggestion
  nativeBuildInputs = lib.optionals desktopVideoGUI [ qt5.wrapQtAppsHook ];
```
