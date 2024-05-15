From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cdemu: updates, fixes and build simplification
Date: Wed, 15 May 2024 11:24:06 +0000
Message-ID: <311780.rc1601451210@nixpkgs.nixlore.dev>
In-Reply-To: <311780.rc1601133029@nixpkgs.nixlore.dev>
References: <311780@nixpkgs.nixlore.dev> <311780.rc1601133029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311780#discussion_r1601451210
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/cdemu/analyzer.nix b/pkgs/applications/emulators/cdemu/analyzer.nix
> @@ -1,20 +1,14 @@
> [...]
> -        --set GI_TYPELIB_PATH "$GI_TYPELIB_PATH" \
> -        --prefix XDG_DATA_DIRS : "$out/share:$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH"
> -    '';
> -  };
> +                  python3Packages.pygobject3 python3Packages.matplotlib ];
> +  nativeBuildInputs = [ gobject-introspection cmake wrapGAppsHook3 intltool ];
> +  postFixup = ''
> +    wrapProgram $out/bin/image-analyzer \

Partially my bad: I managed to fix this with the info you provided @jtojnar 

```sh
makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
```

However: When going that route, we suddenly only have `dconf` and `gobject-introspection` on the `GI_TYPELIB_PATH`, which makes the gtk3 import fail:

```console
ValueError: Namespace Gtk not available
```
