From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitify: init at 5.16.1
Date: Wed, 20 Nov 2024 00:13:04 +0000
Message-ID: <338744.rc1849325259@nixpkgs.nixlore.dev>
In-Reply-To: <338744.rc1848822687@nixpkgs.nixlore.dev>
References: <338744@nixpkgs.nixlore.dev> <338744.rc1848822687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338744#discussion_r1849325259
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitify/package.nix b/pkgs/by-name/gi/gitify/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +        ''
> +          mkdir -p $out/share/gitify
> +          cp -r dist/*-unpacked/{locales,resources{,.pak}} $out/share/gitify
> +
> +          for size in 16 32 48 64 128 256 512 1024; do
> +            mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
> +            magick assets/images/app-icon.ico -resize "$size"x"$size" $out/share/icons/hicolor/"$size"x"$size"/apps/gitify.png
> +          done

Thanks for the review!
I will leave only the size of the original icon, which is 256x256.
