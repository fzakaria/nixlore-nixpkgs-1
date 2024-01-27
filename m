From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: add macos support
Date: Sat, 27 Jan 2024 03:45:47 +0000
Message-ID: <283874.rc1468298657@nixpkgs.nixlore.dev>
In-Reply-To: <283874.rc1468106033@nixpkgs.nixlore.dev>
References: <283874@nixpkgs.nixlore.dev> <283874.rc1468106033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283874#discussion_r1468298657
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

Right, in this case I'm attempting to modify the .app in $out instead of moving Mullvad Browser.app to the privileged, system-wide /Applications folder (which would require elevated privileges to edit and shouldn't be necessary just to execute the binary in the .app).

So for now, would it be reasonable to not include the distribution.ini and policies.json and just leave that section commented out?

I reached out on Matrix to see if anyone has other ideas/suggestions.
