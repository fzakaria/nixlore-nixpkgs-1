From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alvr: 20.11.1 -> 20.12.1
Date: Sun, 19 Jan 2025 01:32:54 +0000
Message-ID: <374869.rc1921308198@nixpkgs.nixlore.dev>
In-Reply-To: <374869.patch.7ba9030c138f@nixpkgs.nixlore.dev>
References: <374869@nixpkgs.nixlore.dev> <374869.patch.7ba9030c138f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374869#discussion_r1921308198
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alvr/package.nix b/pkgs/by-name/al/alvr/package.nix
> @@ -130,7 +125,7 @@ rustPlatform.buildRustPackage rec {
>  
>    postInstall = ''
>      install -Dm755 ${src}/alvr/xtask/resources/alvr.desktop $out/share/applications/alvr.desktop
> -    install -Dm644 ${src}/resources/alvr.png $out/share/icons/hicolor/256x256/apps/alvr.png
> +    install -Dm644 ${src}/resources/ALVR-Icon.svg $out/share/icons/hicolor/256x256/apps/ALVR-Icon.svg

The desktop file is still looking for an icon named alvr, and vector icons should be added to the `scalable` folder and not to a specific resolution.

```suggestion
    install -Dm644 ${src}/resources/ALVR-Icon.svg $out/share/icons/hicolor/scalable/apps/alvr.svg
```
