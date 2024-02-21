From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stereotool: init at 10.21
Date: Wed, 21 Feb 2024 15:25:20 +0000
Message-ID: <288992.rc1497785304@nixpkgs.nixlore.dev>
In-Reply-To: <288992.rc1491428801@nixpkgs.nixlore.dev>
References: <288992@nixpkgs.nixlore.dev> <288992.rc1491428801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288992#discussion_r1497785304
X-GitHub-Login: tobiasBora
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

Yeah, it is definitely giving very good results, you can definitely use it (but double check notably for the inline code), see also the web version here https://nix-community.github.io/nixpkgs-fmt/ The community is working on a new one with new rules from an RFC, but so far it has not been deployed at as far as I know, so use nixpkgs-fmt.
