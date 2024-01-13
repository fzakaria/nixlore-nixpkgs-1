From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edcas-client: init at 0.2.6
Date: Sat, 13 Jan 2024 00:46:03 +0000
Message-ID: <280601.rc1451057029@nixpkgs.nixlore.dev>
In-Reply-To: <280601.patch.1eb69c32348f@nixpkgs.nixlore.dev>
References: <280601@nixpkgs.nixlore.dev> <280601.patch.1eb69c32348f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280601#discussion_r1451057029
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edcas-client/package.nix b/pkgs/by-name/ed/edcas-client/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  postFixup = ''
> +    patchelf --set-rpath "${lib.makeLibraryPath rpathLibs}:$(patchelf --print-rpath $out/bin/edcas-client)" $out/bin/edcas-client
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/etc/ $out/usr/share $out/graphics/logo
> +    install -Dm644 $src/graphics/logo/edcas_128.png $src/graphics/logo/edcas.png "$out/graphics/logo"

```suggestion
    install -D -m 644 $src/graphics/logo/edcas_128.png $out/share/icons/hicolor/128x128/apps/edcas.png
```
Also, consider adding a `.desktop` file (using `copyDesktopItems` and `makeDesktopItem`)
