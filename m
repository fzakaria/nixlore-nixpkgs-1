From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: add macos support
Date: Fri, 26 Jan 2024 22:38:15 +0000
Message-ID: <283874.rc1468211392@nixpkgs.nixlore.dev>
In-Reply-To: <283874.rc1468106033@nixpkgs.nixlore.dev>
References: <283874@nixpkgs.nixlore.dev> <283874.rc1468106033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283874#discussion_r1468211392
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

@felschr so have been digging into this and it seems Firefox has some helpful documentation:

https://support.mozilla.org/en-US/kb/deploying-firefox-customizations-macos

I added this to the installPhase, but was unable to get things working (no matter what, MacOS complained the package was broken):

```
    ${darwin.xattr}/bin/xattr -r -d com.apple.quarantine "$out/Applications/Mullvad Browser.app"
    install -Dvm644 ${distributionIni} "$out/Applications/Mullvad Browser.app/Resources/distribution/distribution.ini"
    install -Dvm644 ${policiesJson} "$out/Applications/Mullvad Browser.app/Resources/distribution/policies.json"
```

Tbh, I don't see it being _hugely_ important to provide `distribution.ini` or `policies.json` while having to circumvent Apple's quarantining.

However, if you (or anyone) knows how to get around this, I'd be happy to try other solutions.
