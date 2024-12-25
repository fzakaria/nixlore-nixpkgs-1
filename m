From: "geodic" <geodic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tabby-terminal: init at 1.0.223
Date: Wed, 25 Dec 2024 03:14:39 +0000
Message-ID: <368048.rc1897069144@nixpkgs.nixlore.dev>
In-Reply-To: <368048.rc1897064779@nixpkgs.nixlore.dev>
References: <368048@nixpkgs.nixlore.dev> <368048.rc1897064779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368048#discussion_r1897069144
X-GitHub-Login: geodic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
> @@ -0,0 +1,215 @@
> [...]
> +      + ''
> +          kill $!
> +          yarn build
> +
> +          mkdir -p $out/share/tabby
> +          mkdir -p $out/bin
> +          cp -r . $out/share/tabby
> +          makeWrapper "${electron_29}/bin/electron" "$out/bin/tabby" --add-flags "$out/share/tabby/app" --set TABBY_DEV 1

The code checks for TABBY_DEV, and alters a few import paths based on its value. Their default values are set to something that would exist with electron-builder, which we are not using.
