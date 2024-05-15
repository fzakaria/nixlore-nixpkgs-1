From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cdemu: updates, fixes and build simplification
Date: Wed, 15 May 2024 13:00:28 +0000
Message-ID: <311780.rc1601602226@nixpkgs.nixlore.dev>
In-Reply-To: <311780.rc1601133029@nixpkgs.nixlore.dev>
References: <311780@nixpkgs.nixlore.dev> <311780.rc1601133029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311780#discussion_r1601602226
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

I did both. It already works. But I change it to `buildPythonApplication` together with `makeWrapperArgs+=("''${gappsWrapperArgs[@]}")`, then it suddenly doesn't any more.
