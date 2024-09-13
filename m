From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icestudio: init at unstable-2024-07-11
Date: Fri, 13 Sep 2024 11:47:18 +0000
Message-ID: <326358.rc1758718889@nixpkgs.nixlore.dev>
In-Reply-To: <326358.patch.38cf715c4d96@nixpkgs.nixlore.dev>
References: <326358@nixpkgs.nixlore.dev> <326358.patch.38cf715c4d96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326358#discussion_r1758718889
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icestudio/package.nix b/pkgs/by-name/ic/icestudio/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    cp -r dist/tmp $out
> +    mkdir -p $out/share/applications
> +    cp res/AppImage/icestudio.AppDir/Icestudio.desktop $out/share/applications/
> +    substituteInPlace $out/share/applications/Icestudio.desktop \
> +      --replace-fail "/usr/bin/icestudio" "$out/bin/icestudio"

```suggestion
      --replace-fail "/usr/bin/icestudio" "icestudio"
```

I think using the executable name is enough here. I don't know if having the full path will break the desktop file on updates/garbage collection.

Also, you can alternatively use [makeDesktopItem](https://github.com/NixOS/nixpkgs/blob/master/doc/build-helpers/trivial-build-helpers.chapter.md#makedesktopitem-trivial-builder-makedesktopitem) instead of copying the desktop file over.
