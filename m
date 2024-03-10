From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deltatouch: init at 1.4.0
Date: Sun, 10 Mar 2024 02:58:42 +0000
Message-ID: <289642.rc1518710733@nixpkgs.nixlore.dev>
In-Reply-To: <289642.rc1517718983@nixpkgs.nixlore.dev>
References: <289642@nixpkgs.nixlore.dev> <289642.rc1517718983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289642#discussion_r1518710733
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

> it works on Ubuntu Touch, but not on Nix

Commit seems to work fine for me. Not sure what state the application is stuck in on my end, so I had to add a translation for it to show up (immediately jumps to this "Known accounts" screen that I can't exit), but the catalogue gets loaded & can be used with that commit.

![image](https://github.com/NixOS/nixpkgs/assets/23431373/96daa255-7757-420d-9a8a-917ea43e1ad1)
