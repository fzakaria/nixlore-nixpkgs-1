From: "RudiOnTheAir" <RudiOnTheAir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stereotool: init at 10.21
Date: Tue, 20 Feb 2024 15:18:23 +0000
Message-ID: <288992.rc1496005911@nixpkgs.nixlore.dev>
In-Reply-To: <288992.rc1491428801@nixpkgs.nixlore.dev>
References: <288992@nixpkgs.nixlore.dev> <288992.rc1491428801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288992#discussion_r1496005911
X-GitHub-Login: RudiOnTheAir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stereotool/package.nix b/pkgs/by-name/st/stereotool/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +    runHook preInstall
> +    install -Dm755 alsa $out/bin/stereo_tool_gui
> +    wrapProgram $out/bin/stereo_tool_gui --prefix PATH : ${lib.makeBinPath [ libsForQt5.kdialog ]}
> +    install -Dm755 jack $out/bin/stereo_tool_gui_jack
> +    wrapProgram $out/bin/stereo_tool_gui_jack --prefix PATH : ${lib.makeBinPath [ libsForQt5.kdialog ]}
> +    install -Dm755 cmd $out/bin/stereo_tool_cmd
> +    mkdir -p $out/share/icons/hicolor/48x48/apps
> +    cp ${ ./stereo-tool-icon.png } $out/share/icons/hicolor/48x48/apps/stereo-tool-icon.png

OK, to get it running, i have added the icon to my webserver, later it would be simple to switch over to the maintainers url...
OK, but there it something wrong and it maybe has to do with the changes related to the icon download part... And i don't believe i have to change that ; to )..?!
