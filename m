From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: add macos support
Date: Sat, 27 Jan 2024 17:37:31 +0000
Message-ID: <283874.rc1468539522@nixpkgs.nixlore.dev>
In-Reply-To: <283874.rc1468103015@nixpkgs.nixlore.dev>
References: <283874@nixpkgs.nixlore.dev> <283874.rc1468103015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283874#discussion_r1468539522
X-GitHub-Login: heywoodlh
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

> touch "$MB_IN_STORE/system-install"
> Tor Browser, at least on Linux, is a portable package and stores its state within its own folder.
Creating this system-install file causes it to store its state in a user directory (~/.mullvad/mullvadbrowser on Linux) instead. Not sure how this works on macOS, perhaps you could tell me where it stores its state with the current setup.

The comparable `~/.mullvad/mullvadbrowser` directory is `~/Library/Application Support/MullvadBrowser` on MacOS:

https://github.com/NixOS/nixpkgs/assets/18178614/04e8a667-ff2c-4bf7-8082-3b637c4dbf8d

Is this `system-install` behavior documented anywhere? My first assumption is that MacOS _always_ uses the `~/Library/Application Support/MullvadBrowser` directory since all apps are self-contained and best-practice on MacOS is to use a comparable directory.

---

The other changes you point out in `buildPhase` -- in my mind -- wouldn't translate to MacOS (i.e. since MacOS apps are self-contained, MacOS doesn't handle fonts the same way Linux does, etc.), although, I appreciate the context and its helpful nonetheless. Would you like me to more fully investigate these and try to copy the same changes in the build?
