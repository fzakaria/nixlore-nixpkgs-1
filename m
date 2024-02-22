From: "RudiOnTheAir" <RudiOnTheAir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stereotool: init at 10.21
Date: Thu, 22 Feb 2024 18:55:18 +0000
Message-ID: <288992.rc1499750575@nixpkgs.nixlore.dev>
In-Reply-To: <288992.rc1491428801@nixpkgs.nixlore.dev>
References: <288992@nixpkgs.nixlore.dev> <288992.rc1491428801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288992#discussion_r1499750575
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

> (except for the indentation of `unpackPhase`, which is properly set if you use https://nix-community.github.io/nixpkgs-fmt/,

I don't understand. I had used that tool direct before committing and it has made changes. I had installed that tool as a package.. And the lines around "unpackPhase".. i havn't touched them after after i had corrected it after your discourse post. (the quote ruined it here, i know) But that seems to do the fmt tool, too...?!

> should be:
 unpackPhase = ''
    for srcFile in $srcs; do
      cp $srcFile $(stripHash $srcFile)
    done
  '';

Honestly i don't how to go futher. I was lucky to work with the "github-desktop". I can imagine that i could use the cmdline tools more one day. But some steps are a bit easier and more comfortable with it to dive into git. I had compiled my radio software for many years, had a private debian repo with selfmade packages, so i thought nix is the new challenge. But that makes not much sence when i have to ask every day.. What do you mean? Maybe the discourse would be the better place to discuss...;)

Btw. I asked the stereotool maint. again for adding the png. Now via another mail addr.
EDIT2:
Got the icon URL and does it like the VersionNoPoint var, so it will not change... But had not commited until now..
