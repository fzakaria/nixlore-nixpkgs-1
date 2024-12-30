From: "eilvelia" <eilvelia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binary-ninja: init at 4.2.6455
Date: Mon, 30 Dec 2024 14:26:13 +0000
Message-ID: <360314.rc1899579434@nixpkgs.nixlore.dev>
In-Reply-To: <360314.patch.9f29f3d7d022@nixpkgs.nixlore.dev>
References: <360314@nixpkgs.nixlore.dev> <360314.patch.9f29f3d7d022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360314#discussion_r1899579434
X-GitHub-Login: eilvelia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binaryninja-free/package.nix b/pkgs/by-name/bi/binaryninja-free/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    stdenv.cc.cc.lib
> +    wayland
> +    xcbutilimage
> +    xcbutilkeysyms
> +    xcbutilrenderutil
> +    xcbutilwm
> +  ];
> +

It would be nice to have a `.desktop` file for binary ninja (see [linux-setup.sh](https://github.com/Vector35/binaryninja-api/blob/7323628022239278956504476997716316149930/scripts/linux-setup.sh) for the desktop file generation they use in the personal version)

For example:

```nix
  nativeBuildInputs = [
    # .....
    copyDesktopItems
  ];

  icon = fetchurl {
    url = "https://raw.githubusercontent.com/Vector35/binaryninja-api/448f40be71dffa86a6581c3696627ccc1bdf74f2/docs/img/logo.png";
    hash = "sha256-TzGAAefTknnOBj70IHe64D6VwRKqIDpL4+o9kTw0Mn4=";
  };

  desktopItems = [
    (makeDesktopItem {
      name = "com.vector35.binaryninja";
      desktopName = "Binary Ninja Free";
      comment = "A Reverse Engineering Platform";
      exec = "binaryninja";
      icon = "binaryninja";
      mimeTypes = [ "application/x-binaryninja" "x-scheme-handler/binaryninja" ];
      categories = [ "Utility" ];
    })
  ];

  installPhase = ''
    # .....

    install -Dm644 ${icon} $out/share/icons/hicolor/256x256/apps/binaryninja.png

    runHook postInstall
  '';
```
