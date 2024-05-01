From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.youtube-chat: init at unstable-2024-06-08
Date: Wed, 01 May 2024 11:05:52 +0000
Message-ID: <264578.rc1586183455@nixpkgs.nixlore.dev>
In-Reply-To: <264578.r2033454574@nixpkgs.nixlore.dev>
References: <264578@nixpkgs.nixlore.dev> <264578.r2033454574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264578#discussion_r1586183455
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpv-youtube-chat.nix b/pkgs/applications/video/mpv/scripts/mpv-youtube-chat.nix
> @@ -0,0 +1,37 @@
> [...]
> +      "opts['yt-dlp-path'] = '${lib.getExe yt-dlp}'"
> +  '';
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -D -t $out/share/mpv/scripts main.lua

This script is [directory-packaged](https://mpv.io/manual/master/#script-location):
> If a script is a directory (either if a directory is passed to --script, or any sub-directories in the script directory, such as for example ~/.config/mpv/scripts/something/), then the directory represents a single script. The player will try to load a file named main.x, where x is replaced with the file extension. For example, if main.lua exists, it is loaded with the Lua scripting backend.

`scriptName` should be `youtube-chat` and the script installed in `scripts/youtube-chat/main.lua`.  When using the [`mpvScripts.buildLua`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/video/mpv/scripts/buildLua.nix) helper, just set `scriptPath = ".";`
