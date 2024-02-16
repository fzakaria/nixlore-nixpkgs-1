From: "RudiOnTheAir" <RudiOnTheAir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stereotool: init at 10.21
Date: Fri, 16 Feb 2024 17:16:25 +0000
Message-ID: <288992.rc1492768772@nixpkgs.nixlore.dev>
In-Reply-To: <288992.rc1491428801@nixpkgs.nixlore.dev>
References: <288992@nixpkgs.nixlore.dev> <288992.rc1491428801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288992#discussion_r1492768772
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

I've asked hin. He said:
_What I can also do is upload it alongside the binaries, that way each version can theoretically have a different logo. Would that make sense, or not at all? If we ever want to change it, it wouldn't change for older versions if we do it that way (and if you're hashing it that might be a good idea)._
I'm waiting for the URL like this https://download.thimeo.com/stereo_tool_logo_10.png
