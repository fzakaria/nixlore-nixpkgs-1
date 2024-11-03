From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple64: add desktop file
Date: Sun, 03 Nov 2024 23:37:24 +0000
Message-ID: <353525.rc1827093354@nixpkgs.nixlore.dev>
In-Reply-To: <353525.patch.1e4b73dad805@nixpkgs.nixlore.dev>
References: <353525@nixpkgs.nixlore.dev> <353525.patch.1e4b73dad805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353525#discussion_r1827093354
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simple64/package.nix b/pkgs/by-name/si/simple64/package.nix
> @@ -84,13 +87,32 @@ stdenv.mkDerivation (finalAttrs: {
>      mkdir -p $out/share/simple64 $out/bin
>      cp -r simple64/* $out/share/simple64
>  
> +    mkdir -p $out/share/icons/hicolor/scalable/apps
> +    install -Dm644 ./simple64-gui/icons/simple64.svg $out/share/icons/hicolor/scalable/apps/

nit: there is a way to do this in one line:

```suggestion
    install -Dm644 ./simple64-gui/icons/simple64.svg -t $out/share/icons/hicolor/scalable/apps/
```
or
```suggestion
    install -Dm644 ./simple64-gui/icons/simple64.svg $out/share/icons/hicolor/scalable/apps/simple64.svg
```

(the latter is mostly useful if the file copied needs to have a different name after copying)
