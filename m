From: "pks-t" <pks-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kodiPackages.sendtokodi: fix PYTHON_PATH conflict with Kodi and yt-dlp
Date: Fri, 27 Jun 2025 12:08:53 +0000
Message-ID: <420504.rc2171848192@nixpkgs.nixlore.dev>
In-Reply-To: <420504.rc2171818682@nixpkgs.nixlore.dev>
References: <420504@nixpkgs.nixlore.dev> <420504.rc2171818682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420504#discussion_r2171848192
X-GitHub-Login: pks-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/sendtokodi/default.nix b/pkgs/applications/video/kodi/addons/sendtokodi/default.nix
> @@ -9,37 +9,34 @@
> [...]
> -    # Remove vendored youtube-dl and yt-dlp libraries.
> -    rm -r lib/
> +    # Remove youtube-dl, which is unmaintained and vulnerable.
> +    rm -r lib/youtube_dl lib/youtube_dl_version
> +    # Replace yt-dlp with our own packaged version thereof.
> +    rm -r lib/yt_dlp
> +    echo "${lib.strings.getVersion kodi.pythonPackages.yt-dlp}" >lib/yt_dlp_version
> +    cp -r ${kodi.pythonPackages.yt-dlp}/${kodi.pythonPackages.python.sitePackages}/yt_dlp lib/

No, I didn't, but good idea. I'll give it a try and update the PR in a bit if successful :+1:
