From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pixelflasher: init at 7.11.1.0
Date: Sun, 02 Feb 2025 11:34:42 +0000
Message-ID: <336191.rc1938469193@nixpkgs.nixlore.dev>
In-Reply-To: <336191.patch.e5c477ab5735@nixpkgs.nixlore.dev>
References: <336191@nixpkgs.nixlore.dev> <336191.patch.e5c477ab5735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336191#discussion_r1938469193
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixelflasher/package.nix b/pkgs/by-name/pi/pixelflasher/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +  buildPhase = ''
> +    sh build.sh
> +  '';
> +
> +  installPhase = ''
> +    install -D dist/PixelFlasher $out/bin/pixelflasher
> +    install -D images/icon-dark-256.png $out/share/pixmaps/pixelflasher.png
> +    ln -s ${finalAttrs.desktopItem}/share/applications $out/share/

```suggestion
    runHook preInstall
    install -D dist/PixelFlasher $out/bin/pixelflasher
    install -D images/icon-dark-256.png $out/share/pixmaps/pixelflasher.png
    runHook postInstall
```
Use `copyDesktopItems` instead
