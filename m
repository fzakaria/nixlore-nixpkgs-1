From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: add macos support
Date: Sun, 18 Feb 2024 17:52:48 +0000
Message-ID: <283874.rc1493815746@nixpkgs.nixlore.dev>
In-Reply-To: <283874.rc1468106033@nixpkgs.nixlore.dev>
References: <283874@nixpkgs.nixlore.dev> <283874.rc1468106033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283874#discussion_r1493815746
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

@felschr I discovered that on MacOS you can break autoupdating for Mullvad Browser by making the directory it uses for updates user-immutable. The directory in question is `~/Library/Application\ Support/MullvadBrowser/UpdateInfo/`.

Potentially, I could write a wrapper script that does something like this:

```
echo 'Disable auto-updates'
chflags -R uchg "$HOME/Library/Application Support/MullvadBrowser/UpdateInfo/"
"$out/Applications/Mullvad Browser.app/Contents/MacOS/mullvadbrowser"

echo 'Re-enabling auto-updates'
chflags -R nouchg "$HOME/Library/Application Support/MullvadBrowser/UpdateInfo/"
```

When this directory is immutable, Mullvad Browser fails with an "unknown error" when checking for updates (but the functionality of the app is unaffected).

Would this be an unreasonable workaround to implement? It's kind of hack-ey so my feelings won't be hurt if it's a no-go. :smile:
