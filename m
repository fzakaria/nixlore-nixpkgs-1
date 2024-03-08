From: "lk108" <lk108@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deltatouch: init at 1.4.0
Date: Fri, 08 Mar 2024 14:05:09 +0000
Message-ID: <289642.rc1517759709@nixpkgs.nixlore.dev>
In-Reply-To: <289642.rc1517718983@nixpkgs.nixlore.dev>
References: <289642@nixpkgs.nixlore.dev> <289642.rc1517718983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289642#discussion_r1517759709
X-GitHub-Login: lk108
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deltatouch/package.nix b/pkgs/by-name/de/deltatouch/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    substituteInPlace deltatouch.desktop.in \
> +      --replace-fail 'Icon=assets/logo.svg' 'Icon=deltatouch'
> +
> +    # Make localisation work
> +    substituteInPlace qml/Main.qml \
> +      --replace-fail 'Component.onCompleted: {' 'Component.onCompleted: {
> +        i18n.domain = "deltatouch.lotharketterer"
> +        i18n.bindtextdomain("deltatouch.lotharketterer", "${placeholder "out"}/share/locale")'

I can try to add it to Main.qml, but I'm not sure how to handle the "placeholder out" part.
