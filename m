From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] finamp: init at 0.9.8-beta
Date: Sat, 22 Jun 2024 07:08:09 +0000
Message-ID: <315139.rc1649587949@nixpkgs.nixlore.dev>
In-Reply-To: <315139.patch.0888dbc7fbb7@nixpkgs.nixlore.dev>
References: <315139@nixpkgs.nixlore.dev> <315139.patch.0888dbc7fbb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315139#discussion_r1649587949
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/finamp/package.nix b/pkgs/by-name/fi/finamp/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  postInstall = ''
> +    d=$out/share/icons/hicolor/scalable/apps
> +    mkdir -p $d
> +    cp $src/assets/icon/icon_foreground.svg $d/finamp.svg
> +
> +    mkdir -p $out/share/applications
> +    cp $desktopItem/share/applications/*.desktop $out/share/applications

Use `desktopItems` with `copyDesktopItems` hook instead.
