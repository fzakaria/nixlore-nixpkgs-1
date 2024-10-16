From: "limo-app" <limo-app@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limo: init at 1.0.8.2; libloot: init at 0.24.1
Date: Wed, 16 Oct 2024 00:10:47 +0000
Message-ID: <342877.rc1802148548@nixpkgs.nixlore.dev>
In-Reply-To: <342877.rc1796280792@nixpkgs.nixlore.dev>
References: <342877@nixpkgs.nixlore.dev> <342877.rc1796280792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342877#discussion_r1802148548
X-GitHub-Login: limo-app
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limo/package.nix b/pkgs/by-name/li/limo/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    (lib.cmakeFeature "LIBUNRAR_INCLUDE_DIR" "${lib.getDev unrar}/include/unrar")
> +    (lib.cmakeFeature "LIBUNRAR_PATH" "unrar")
> +  ];
> +
> +  postInstall = ''
> +    install -Dm644 ../flatpak/io.github.limo_app.limo.png -t $out/share/icons/hicolor/512x512/apps
> +    install -Dm644 ../flatpak/io.github.limo_app.limo.desktop -t $out/share/applications
> +  '';

Apologies for the late reply, i was away for a while.

> I believe there are also a lot of icons that are supposed to come from the user's icon theme.

All icons, except for *filter_accept.svg*, *filter_reject.svg* and *logo.png* from the *resources* directory, are supposed to be taken from the user's icon theme by calling [QIcon::fromTheme](https://doc.qt.io/qt-5/qicon.html#fromTheme). I am using KDE's Breeze theme which comes with every icon needed for the app. In my testing, the icons also worked for Ubuntu 24.04 with GNOME.

> is that the app tries to use a relative path when it is not a flatpak bulid.

This is correct. I expected that almost everybody would use the flatpak version and therefore did not put much thought into where additional resources should be installed to otherwise.

I will update the CMake file with non flatpak installation instructions for the next update. If it helps i could also add a list of every icon used or add a directory containing the icons themselves.
Please note that Limo is currently still using Qt 5, in case that causes any issues. I will most likely make the switch to Qt 6 in the update after the next update.
