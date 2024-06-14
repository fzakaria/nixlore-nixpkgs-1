From: "repomaa" <repomaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ksoloti: init at 1.0.12-8
Date: Fri, 14 Jun 2024 07:58:12 +0000
Message-ID: <319591.rc1639428035@nixpkgs.nixlore.dev>
In-Reply-To: <319591.rc1638718950@nixpkgs.nixlore.dev>
References: <319591@nixpkgs.nixlore.dev> <319591.rc1638718950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319591#discussion_r1639428035
X-GitHub-Login: repomaa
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

it didn't for me, when I tried it but maybe it's also a matter of missing the runHook commands
