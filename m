From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: add macos support
Date: Sun, 28 Jan 2024 22:07:09 +0000
Message-ID: <283874.rc1468947175@nixpkgs.nixlore.dev>
In-Reply-To: <283874.rc1468106033@nixpkgs.nixlore.dev>
References: <283874@nixpkgs.nixlore.dev> <283874.rc1468106033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283874#discussion_r1468947175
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

Found this just now: https://support.mozilla.org/en-US/kb/managing-policies-macos-desktops

Gonna give it a try 🤞🏻
