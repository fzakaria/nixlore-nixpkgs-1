From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deltatouch: init at 1.4.0
Date: Sun, 10 Mar 2024 11:08:43 +0000
Message-ID: <289642.rc1518822466@nixpkgs.nixlore.dev>
In-Reply-To: <289642.rc1517718983@nixpkgs.nixlore.dev>
References: <289642@nixpkgs.nixlore.dev> <289642.rc1517718983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289642#discussion_r1518822466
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

> You don't have the icons set up

Gah, right. Laziness be damned… :sweat_smile: 

> In package.nix, the `substituteInPlace po/CMakeLists.txt` and `substituteInPlace qml/Main.qml` parts should now be removed, right?

Yes.

> `QLocale::system().name()` in C++ returns de_DE, but `i18n.language` in Main.qml is empty.

Hmm. You might need to look into how LUITK sets this, and what environment variables are used to determine it: https://gitlab.com/ubports/development/core/lomiri-ui-toolkit/-/blob/355b2c09a64efddc80b7ea9fbcc9d1462d7573cf/src/LomiriToolkit/i18n.cpp#L62-71
