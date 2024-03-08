From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deltatouch: init at 1.4.0
Date: Fri, 08 Mar 2024 13:29:19 +0000
Message-ID: <289642.rc1517718983@nixpkgs.nixlore.dev>
In-Reply-To: <289642.patch.1d093cb42658@nixpkgs.nixlore.dev>
References: <289642@nixpkgs.nixlore.dev> <289642.patch.1d093cb42658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289642#discussion_r1517718983
X-GitHub-Login: OPNA2608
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

This could prolly still be done better… Either submitted upstream somehow (and tested in the click usecase) as mentioned earlier, or done as a vendored patch (which would require occasional fixing on bumps, and maybe some shuffling around to get the correct `$out` in there)…

Prolly fine for now, but I'll put giving this another look onto my Lomiri TODO list if you can't take a look at tackling this.
