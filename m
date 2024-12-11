From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatsie: Add desktop entry and install icons
Date: Wed, 11 Dec 2024 12:52:20 +0000
Message-ID: <363929.rc1880145473@nixpkgs.nixlore.dev>
In-Reply-To: <363929.patch.a264d75d5c08@nixpkgs.nixlore.dev>
References: <363929@nixpkgs.nixlore.dev> <363929.patch.a264d75d5c08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363929#discussion_r1880145473
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whatsie/package.nix b/pkgs/by-name/wh/whatsie/package.nix
> @@ -43,6 +52,9 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook preInstall
>  
>      install -Dm755 whatsie -t $out/bin
> +    mkdir -p $out/share/icons/hicolor/scalable/apps
> +    cp $src/snap/gui/icon.svg $out/share/icons/hicolor/scalable/apps/whatsie.svg
> +    install -Dm644 $desktopItem/share/applications/* -t $out/share/applications/

```suggestion
    install -Dm644 snap/gui/icon.svg $out/share/icons/hicolor/scalable/apps/whatsie.svg
```
