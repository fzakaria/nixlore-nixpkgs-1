From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidyPackages: modernize and clean up
Date: Fri, 11 Jul 2025 22:02:33 +0000
Message-ID: <424443.rc2201955463@nixpkgs.nixlore.dev>
In-Reply-To: <424443.patch.0c1a3a55ca00@nixpkgs.nixlore.dev>
References: <424443@nixpkgs.nixlore.dev> <424443.patch.0c1a3a55ca00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424443#discussion_r2201955463
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/youtube.nix b/pkgs/applications/audio/mopidy/youtube.nix
> @@ -49,6 +29,25 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +  dependencies = [
> +    mopidy
> +    pythonPackages.beautifulsoup4
> +    pythonPackages.cachetools
> +    pythonPackages.pykka
> +    pythonPackages.requests
> +    pythonPackages.ytmusicapi
> +    pythonPackages.yt-dlp

`yt-dlp` is just imported as a python package, but previously it was provided as a python application (and those can still be imported just like a python package).
I made it explicitly use `pythonPackages.yt-dlp`
