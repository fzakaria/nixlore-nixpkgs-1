From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comictagger: init at 1.5.5
Date: Mon, 26 May 2025 06:18:13 +0000
Message-ID: <361155.rc2106615427@nixpkgs.nixlore.dev>
In-Reply-To: <361155.patch.2697e255c4c3@nixpkgs.nixlore.dev>
References: <361155@nixpkgs.nixlore.dev> <361155.patch.2697e255c4c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361155#discussion_r2106615427
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comictagger/package.nix b/pkgs/by-name/co/comictagger/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  };
> +
> +  dontWrapQtApps = true;
> +
> +  postInstall = ''
> +    for size in 16 32 48 64 128 256 512; do
> +      mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
> +      ${lib.getExe imagemagick} convert -resize "$size"x"$size" comictaggerlib/graphics/app.png $out/share/icons/hicolor/"$size"x"$size"/apps/ComicTagger.png

```suggestion
      magick convert -resize "$size"x"$size" comictaggerlib/graphics/app.png $out/share/icons/hicolor/"$size"x"$size"/apps/ComicTagger.png
```
