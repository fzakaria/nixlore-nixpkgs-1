From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ksoloti: init at 1.0.12-8
Date: Thu, 13 Jun 2024 18:35:52 +0000
Message-ID: <319591.rc1638718950@nixpkgs.nixlore.dev>
In-Reply-To: <319591.patch.ea615cc6ccb3@nixpkgs.nixlore.dev>
References: <319591@nixpkgs.nixlore.dev> <319591.patch.ea615cc6ccb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319591#discussion_r1638718950
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ks/ksoloti/package.nix b/pkgs/by-name/ks/ksoloti/package.nix
> @@ -0,0 +1,181 @@
> [...]
> +    substituteInPlace $out/opt/ksoloti/Ksoloti.sh --replace "'AXOLOTI_HOME'" '"$XDG_DATA_HOME/ksoloti"'
> +    mkdir -p $out/bin
> +    ln -s $out/opt/ksoloti/Ksoloti.sh $out/bin/ksoloti
> +
> +    mkdir -p $out/lib/udev/rules.d
> +    cp platform_linux/49-axoloti.rules $out/lib/udev/rules.d
> +    install -Dm444 src/main/java/resources/ksoloti_icon_256.png $out/share/pixmaps/ksoloti.png
> +    copyDesktopItems

I believe this calls itself as long as it's included in `nativeBuildInputs`

```suggestion
```
