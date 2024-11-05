From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stardrop: init at 1.2.1
Date: Tue, 05 Nov 2024 18:06:48 +0000
Message-ID: <350713.rc1829801089@nixpkgs.nixlore.dev>
In-Reply-To: <350713.patch.a0310cbae382@nixpkgs.nixlore.dev>
References: <350713@nixpkgs.nixlore.dev> <350713.patch.a0310cbae382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350713#discussion_r1829801089
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stardrop/package.nix b/pkgs/by-name/st/stardrop/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    postInstall = builtins.concatStringsSep "\n" (
> +      map (theme: "cp ${theme} $out/lib/stardrop/Themes/${builtins.baseNameOf theme}") extraThemes
> +    );
> +
> +    postFixup = ''
> +      for size in 16 24 32 48 64 128 256; do
> +        mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
> +          magick ${./stardrop.ico} -background none -resize "$size"x"$size" -flatten \

I don't think the icon needs to be converted to all possible sizes.
