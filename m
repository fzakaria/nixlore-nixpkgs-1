From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: add macos support
Date: Fri, 26 Jan 2024 20:13:24 +0000
Message-ID: <283874.rc1468103015@nixpkgs.nixlore.dev>
In-Reply-To: <283874.r1846447057@nixpkgs.nixlore.dev>
References: <283874@nixpkgs.nixlore.dev> <283874.r1846447057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283874#discussion_r1468103015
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

The `buildPhase` does quite a lot of things for Linux and is basically skipped completely here for macOS.

`touch "$MB_IN_STORE/system-install"`
Tor Browser, at least on Linux, is a portable package and stores its state within its own folder.
Creating this `system-install` file causes it to store its state in a user directory (`~/.mullvad/mullvadbrowser` on Linux) instead. Not sure how this works on macOS, perhaps you could tell me where it stores its state with the current setup.

`FONTCONFIG_FILE=$MB_IN_STORE/fontconfig/fonts.conf`
We need it in the nix package, because we don't invoke the `start-mullvad-browser` wrapper directly.
`start-mullvad-browser` sets up the environment & adds some functionality like `--register-app`/`--unregister-app` and then launches the actual binary. This doesn't fully work on NixOS, so we have our own wrapping where we need to make sure to set important variables like `FONTCONFIG_FILE` to avoid leaking fonts & thus changing the browesr fingerprint.

Then there are a couple of settings, some of those are to avoid capturing nix store paths, some change some defaults like `noscript.firstRunRedirection`.

I hope this already gives you a bit of context about this.
Generally, I think we should try to make the Linux & macOS configurations the same except for OS-specific configuration (pulseaudio, etc.).
