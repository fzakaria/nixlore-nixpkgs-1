From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixel-code: init at 2.1
Date: Wed, 10 Apr 2024 14:01:03 +0000
Message-ID: <295147.rc1559501396@nixpkgs.nixlore.dev>
In-Reply-To: <295147.patch.ac9f9e7eec1c@nixpkgs.nixlore.dev>
References: <295147@nixpkgs.nixlore.dev> <295147.patch.ac9f9e7eec1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295147#discussion_r1559501396
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixel-code/package.nix b/pkgs/by-name/pi/pixel-code/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    hash = "sha256-qu55qXcDL6YIyiFavysI9O2foccvu2Hyw7/JyIMXYv4=";
> +    stripRoot=false;
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D -m444 -t $out/share/fonts/opentype $src/otf/*.otf

```suggestion
    install -D -m444 -t $out/share/fonts/opentype/PixelCode $src/otf/*.otf
```

There should be one more path for them, I think, at least on my system there is:

```
/nix/store/znivrin5aj1034iwqllkim69qnc7his4-home-manager-path/share/fonts/opentype:
NerdFonts  source-han-sans

=> ls /nix/store/znivrin5aj1034iwqllkim69qnc7his4-home-manager-path/share/fonts/opentype/source-han-sans
SourceHanSans.ttc

=> ls /nix/store/znivrin5aj1034iwqllkim69qnc7his4-home-manager-path/share/fonts/opentype/NerdFonts
GeistMonoNerdFont-Black.otf      GeistMonoNerdFontMono-Medium.otf      GeistMonoNerdFontPropo-Bold.otf        GeistMonoNerdFontPropo-UltraLight.otf
GeistMonoNerdFont-Bold.otf       GeistMonoNerdFontMono-Regular.otf     GeistMonoNerdFontPropo-Light.otf       GeistMonoNerdFont-Regular.otf
GeistMonoNerdFont-Light.otf      GeistMonoNerdFontMono-SemiBold.otf    GeistMonoNerdFontPropo-Medium.otf      GeistMonoNerdFont-SemiBold.otf
GeistMonoNerdFont-Medium.otf     GeistMonoNerdFontMono-Thin.otf        GeistMonoNerdFontPropo-Regular.otf     GeistMonoNerdFont-Thin.otf
GeistMonoNerdFontMono-Black.otf  GeistMonoNerdFontMono-UltraBlack.otf  GeistMonoNerdFontPropo-SemiBold.otf    GeistMonoNerdFont-UltraBlack.otf
GeistMonoNerdFontMono-Bold.otf   GeistMonoNerdFontMono-UltraLight.otf  GeistMonoNerdFontPropo-Thin.otf        GeistMonoNerdFont-UltraLight.otf
GeistMonoNerdFontMono-Light.otf  GeistMonoNerdFontPropo-Black.otf      GeistMonoNerdFontPropo-UltraBlack.otf
```
