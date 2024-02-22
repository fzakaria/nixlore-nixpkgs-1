From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stereotool: init at 10.21
Date: Thu, 22 Feb 2024 13:02:16 +0000
Message-ID: <288992.rc1499208911@nixpkgs.nixlore.dev>
In-Reply-To: <288992.rc1491428801@nixpkgs.nixlore.dev>
References: <288992@nixpkgs.nixlore.dev> <288992.rc1491428801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288992#discussion_r1499208911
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

@RudiOnTheAir The latest version seems good to me (except for the indentation of `unpackPhase`, which is properly set if you use https://nix-community.github.io/nixpkgs-fmt/, and the commits where you don't anymore have a single commit mentioning `maintainers: add XXX`), and of course the URL that must be updated once it appears officially online.

The reason ofborg complains is actually more subtle, i is because of a merge conflict (apparently tests are not re-run when a merge conflict occurs). Indeed, you were quite unlucky, as someone added their name in the maintainer list precisely where you were supposed to be added, so now Git does not know if they need to replace this name with yours, add yours before or above etc. So you will have to fix this merge conflict, basically by restarting from the latest `master` branch. Since anyway you need to create a commit `maintainers: add XXX`, and the commit history starts to be a bit ugly, the simplest to solve this is certainly to restart from a clean `git fetch` of the master branch. But it might be worth doing that only once you have the official URL of the picture online, it will save you some squash later.
