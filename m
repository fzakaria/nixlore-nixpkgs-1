From: "nvmd" <nvmd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi-upnext: init at 1.1.9+matrix1
Date: Fri, 14 Jun 2024 22:26:19 +0000
Message-ID: <319239.rc1640404814@nixpkgs.nixlore.dev>
In-Reply-To: <319239.rc1639425561@nixpkgs.nixlore.dev>
References: <319239@nixpkgs.nixlore.dev> <319239.rc1639425561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319239#discussion_r1640404814
X-GitHub-Login: nvmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/upnext/default.nix b/pkgs/applications/video/kodi/addons/upnext/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +buildKodiAddon rec {
> +  pname = "upnext";
> +  namespace = "service.upnext";
> +  version = "1.1.9+matrix.1";
> +
> +  src = fetchzip {
> +    url = "https://mirrors.kodi.tv/addons/${lib.toLower rel}/${namespace}/${namespace}-${version}.zip";

My idea was that setting both the source Url and the homepage to the same Github project introduces the "single source of truth" for both automated scripts and humans which is easily verifiable.

I did, however, confuse (sorry!) `addonUpdateScript` with the one pulling information from Github, so I thought neither the script nor humans could understand where this package is coming from, when was it released and what are the changes.
This information is not easily obtainable from the wiki-page.

So, yes **this url is ok**.

"homepage" still needs to be set to Github to provide an easy clue for human maintainers.

I want to still point out, though, that this is _fragile_ because we don't actually know where Kodi is pulling the sources for the package (or do we? I haven't found it). One day it might be some other place, not the homepage we set here.
This is a rather philosophical question of what we're _really_ packaging here: some "blob" that Kodi provides under the name "upnext", or some very specific project from Github:-)

I get your point about pulling from Kodi's repo – this seems to be overall the better solution for now, my proposal will lack something else.
