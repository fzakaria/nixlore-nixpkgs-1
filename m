From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nordic: pkg installs plasma styles to the wrong directory
Date: Sun, 18 Feb 2024 20:47:50 +0000
Message-ID: <288963.rc1493841429@nixpkgs.nixlore.dev>
In-Reply-To: <288963.patch.5ba5c89194f3@nixpkgs.nixlore.dev>
References: <288963@nixpkgs.nixlore.dev> <288963.patch.5ba5c89194f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288963#discussion_r1493841429
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/nordic/default.nix b/pkgs/data/themes/nordic/default.nix
> @@ -121,10 +121,15 @@ stdenvNoCC.mkDerivation rec {
> [...]
> +    cp -vr $out/share/themes/Nordic/kde/plasma/look-and-feel $out/share/plasma/look-and-feel/
> +    mv -v $out/share/themes/Nordic/kde/plasma/look-and-feel $out/share/plasma/desktoptheme/
>      mv -v $out/share/themes/Nordic/kde/folders/* $out/share/icons/
>      mv -v $out/share/themes/Nordic/kde/cursors/*-cursors $out/share/icons/
>  
> +
> +  rm -rf $out/share/plasma/look-and-feel/*/contents/{logout,osd,components}
> +  rm -rf $out/share/plasma/desktoptheme/*/contents/{{defaults,splash,previews}

```suggestion
    rm -rf $out/share/plasma/look-and-feel/*/contents/{logout,osd,components}
    rm -rf $out/share/plasma/desktoptheme/*/contents/{{defaults,splash,previews}
```
