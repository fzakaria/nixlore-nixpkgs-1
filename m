From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.youtube-chat: init at unstable-2024-06-08
Date: Wed, 01 May 2024 11:08:21 +0000
Message-ID: <264578.rc1586185599@nixpkgs.nixlore.dev>
In-Reply-To: <264578.r2033454574@nixpkgs.nixlore.dev>
References: <264578@nixpkgs.nixlore.dev> <264578.r2033454574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264578#discussion_r1586185599
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpv-youtube-chat.nix b/pkgs/applications/video/mpv/scripts/mpv-youtube-chat.nix
> @@ -0,0 +1,37 @@
> [...]
> +    rev = "90849ac1d03da4d5facda1e03712b6cd57ca364e";
> +    hash = "sha256-22rTiUX6gYR7iknKLoKdBLhY8PMtXIIBLnckt52Sf2E=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace main.lua \
> +      --replace "opts['yt-dlp-path'] = 'yt-dlp'" \
> +      "opts['yt-dlp-path'] = '${lib.getExe yt-dlp}'"

That sounds potentially brittle.  If it breaks in the future, you could rely instead on `wrapMpv` to put `yt-dlp` in `$PATH`:
```nix
passthru.extraWrapperArgs = [
  "--prefix" "PATH" ":" (lib.makeBinPath [ yt-dlp ])
];
```
