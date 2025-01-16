From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comictagger: init at 1.5.5
Date: Thu, 16 Jan 2025 14:12:55 +0000
Message-ID: <361155.rc1918628745@nixpkgs.nixlore.dev>
In-Reply-To: <361155.patch.2697e255c4c3@nixpkgs.nixlore.dev>
References: <361155@nixpkgs.nixlore.dev> <361155.patch.2697e255c4c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361155#discussion_r1918628745
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comictagger/package.nix b/pkgs/by-name/co/comictagger/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  postInstall = ''
> +    for size in 16 32 48 64 128 256 512; do
> +      mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
> +      ${lib.getExe imagemagick} convert -resize "$size"x"$size" comictaggerlib/graphics/app.png $out/share/icons/hicolor/"$size"x"$size"/apps/ComicTagger.png
> +    done
> +    install -D --mode=0644 --target-directory=$out/share/applications/ desktop-integration/linux/ComicTagger.desktop
> +    substituteInPlace $out/share/applications/ComicTagger.desktop --replace-fail \

This file contains `Exec=%%CTSCRIPT%% %F`, you need to replace that with `Exec=comictagger %F`.
