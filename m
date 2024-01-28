From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: add macos support
Date: Sun, 28 Jan 2024 01:29:32 +0000
Message-ID: <283874.rc1468708972@nixpkgs.nixlore.dev>
In-Reply-To: <283874.rc1468106033@nixpkgs.nixlore.dev>
References: <283874@nixpkgs.nixlore.dev> <283874.rc1468106033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283874#discussion_r1468708972
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/mullvad-browser/default.nix b/pkgs/applications/networking/browsers/mullvad-browser/default.nix
> @@ -235,7 +264,16 @@ stdenv.mkDerivation rec {
> [...]
> -  installPhase = ''
> +  installPhase = if stdenv.isDarwin then ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/Applications/"
> +    cp -r "Mullvad Browser/Mullvad Browser.app" "$out/Applications"
> +    chmod +x "$out/Applications/Mullvad Browser.app/Contents/MacOS/mullvadbrowser"
> +    makeWrapper "$out/Applications/Mullvad Browser.app/Contents/MacOS/mullvadbrowser" "$out/bin/mullvad-browser"

So, to test, I reverted Mullvad Browser to 13.0.7 to see what happened with the update mechanism (and maybe figure out if it would work reasonably without `policies.json`). It attempted to automatically download and install the update and then just didn't do anything. Then after closing the app, it wouldn't re-launch. 

So, getting the .app to work with `policies.json` is an absolute priority before this PR can be merged because the auto-update mechanism breaks Mullvad Browser when built with Nix. :thumbsdown:
