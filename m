From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: add macos support
Date: Sat, 27 Jan 2024 17:56:28 +0000
Message-ID: <283874.rc1468542867@nixpkgs.nixlore.dev>
In-Reply-To: <283874.rc1468103015@nixpkgs.nixlore.dev>
References: <283874@nixpkgs.nixlore.dev> <283874.rc1468103015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283874#discussion_r1468542867
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/mullvad-browser/default.nix b/pkgs/applications/networking/browsers/mullvad-browser/default.nix
> @@ -146,7 +170,12 @@ stdenv.mkDerivation rec {
>      categories = [ "Network" "WebBrowser" "Security" ];
>    })];
>  
> -  buildPhase = ''
> +  buildPhase = if stdenv.isDarwin then ''

> Is this system-install behavior documented anywhere? My first assumption is that it doesn't operate the same on MacOS.

Not really, I had quite a few issues even finding & understanding that functionality.
I originally found it used by the Flatpak: https://github.com/flathub/net.mullvad.MullvadBrowser/blob/27161259ff26a28efc839c726ebde9a4d4b4ac29/net.mullvad.MullvadBrowser.yml#L67

However you can find some mentions of `system-install` in Tor Project's GitLab including the source code using it:
https://gitlab.torproject.org/search?scope=issues&search=system-install
https://gitlab.torproject.org/search?search=%22system-install%22&nav_source=navbar&project_id=472&group_id=477&search_code=true&repository_ref=tor-browser-115.7.0esr-13.5-1

And these config files for Mullvad Browser & Tor Browser could also be of interest, as they define the directories:
https://gitlab.torproject.org/tpo/applications/mullvad-browser/-/blob/mullvad-browser-115.6.0esr-13.5-1/browser/config/mozconfigs/mullvad-browser?ref_type=heads
https://gitlab.torproject.org/tpo/applications/tor-browser/-/blob/tor-browser-115.7.0esr-13.5-1/browser/config/mozconfigs/tor-browser?ref_type=heads

> The comparable `~/.mullvad/mullvadbrowser` directory is `~/Library/Application Support/MullvadBrowser` on MacOS

Does it already use that directory without the `system-install` file? In that case the `system-install` is probably not necessary.
