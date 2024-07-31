From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyviz: init at 2.0.0a2
Date: Wed, 31 Jul 2024 11:59:34 +0000
Message-ID: <331086.rc1698388648@nixpkgs.nixlore.dev>
In-Reply-To: <331086@nixpkgs.nixlore.dev>
References: <331086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331086#discussion_r1698388648
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keyviz/package.nix b/pkgs/by-name/ke/keyviz/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  dontUseCmakeConfigure = true;
> +  nativeBuildInputs = [ cmake ];
> +
> +  postInstall = ''
> +    mkdir -p $out/share/icons/hicolor/scalable/apps
> +    ln -s $out/app/data/flutter_assets/assets/img/logo.svg $out/share/icons/hicolor/scalable/apps/keyviz.svg
> +    mkdir -p $out/share/applications
> +    cp $desktopItem/share/applications/*.desktop $out/share/applications

Please use copyDesktopItems instead
