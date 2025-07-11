From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidyPackages: modernize and clean up
Date: Fri, 11 Jul 2025 22:04:11 +0000
Message-ID: <424443.rc2201958761@nixpkgs.nixlore.dev>
In-Reply-To: <424443.patch.0c1a3a55ca00@nixpkgs.nixlore.dev>
References: <424443@nixpkgs.nixlore.dev> <424443.patch.0c1a3a55ca00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424443#discussion_r2201958761
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/youtube.nix b/pkgs/applications/audio/mopidy/youtube.nix
> @@ -49,6 +29,25 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +    mopidy
> +    pythonPackages.beautifulsoup4
> +    pythonPackages.cachetools
> +    pythonPackages.pykka
> +    pythonPackages.requests
> +    pythonPackages.ytmusicapi
> +    pythonPackages.yt-dlp
> +  ] ++ extraPkgs pkgs; # should we remove this? If we do, don't forget to also change the docs!

This was originally added so that `youtube_dl` could be swapped out for `yt_dlp`.
Now, `yt_dlp` is patched in as the default value.
Should we still provide a way to add extra pkgs?
