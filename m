From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limo: init at 1.0.8.2; libloot: init at 0.24.1
Date: Sat, 12 Oct 2024 19:57:41 +0000
Message-ID: <342877.rc1797768716@nixpkgs.nixlore.dev>
In-Reply-To: <342877.rc1796280792@nixpkgs.nixlore.dev>
References: <342877@nixpkgs.nixlore.dev> <342877.rc1796280792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342877#discussion_r1797768716
X-GitHub-Login: MattSturgeon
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

Yep, looking at the [strace log](https://gist.githubusercontent.com/MattSturgeon/397e49829bf2b8ac95f1c51c69139e32/raw/34a83d25a42ab8f9cbf09ba3c0e9c28f296c7bad/strace.log) it does seem to be looking up icon themes for a ton of stuff.

No matches for `.qrc`, `filter_`, or `logo.png` though, so I guess that must all be statically compiled? I had initially assumed `filter_accept.svg` and `filter_reject.svg` should show up in the checkboxes highlighted by https://github.com/NixOS/nixpkgs/pull/342877#issuecomment-2397133222, however looking at the [screenshots on flathub](https://flathub.org/apps/io.github.limo_app.limo), it seems that should be normal icons from the icon theme.

> the `breeze-icons` package seems to have most of the needed icons, however I wasn't able to patch it in. I even tried just changing my actual theme using home-manager, but it didn't seem to work... I don't know too much about theming logic...

I also tried `nix profile install nixpkgs#kdePackages.breeze-icons` however this didn't help. My understanding is that an icon theme being installed should be enough for an app to use its icons, so I'm not sure what's going on here...

Maybe someone in the @NixOS/qt-kde team will have an idea? However I still think we can postpone resolving the issue for a follow up PR if needed.
