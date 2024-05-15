From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cdemu: updates, fixes and build simplification
Date: Wed, 15 May 2024 13:20:49 +0000
Message-ID: <311780.rc1601636962@nixpkgs.nixlore.dev>
In-Reply-To: <311780.rc1601133029@nixpkgs.nixlore.dev>
References: <311780@nixpkgs.nixlore.dev> <311780.rc1601133029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311780#discussion_r1601636962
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

@jtojnar am I doing something wrong here? https://github.com/bendlas/nixpkgs/commit/e4ab3dfcbbc298993c9e59fca6d3c57947237d4b
```console
± $(nix-build . -A image-analyzer --no-out-link)/bin/image-analyzer
Traceback (most recent call last):
  File "/nix/store/lgnv7ay3hi94rzwxvxj1c7k0xi7swy3x-image-analyzer-3.2.6/bin/.image-analyzer-wrapped", line 26, in <module>
    gi.require_version('Gtk', '3.0')
  File "/nix/store/9njwgmbs7jlpsrnnr731k2vv5xqghqr4-python3.11-pygobject-3.48.2/lib/python3.11/site-packages/gi/__init__.py", line 122, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gtk not available
```
As I said, `GI_TYPELIB_PATH` is missing a lot of stuff, compared to the `stdenv.mkDerivation` variant, that's currently in master
```console
± less $(nix-build . -A image-analyzer --no-out-link)/bin/image-analyzer
...
# The C-code for this binary wrapper has been generated using the following command:
makeCWrapper '/nix/store/lgnv7ay3hi94rzwxvxj1c7k0xi7swy3x-image-analyzer-3.2.6/bin/.image-analyzer-wrapped' \
   ...
    --prefix 'GI_TYPELIB_PATH' ':' '/nix/store/bcms6vbac6jyffwyj8y630brpy1il4ks-glib-2.80.0/lib/girepository-1.0:/nix/store/ys2ajfa1bbx0a3axb722na18ymw8h9jy-gobject-introspection-1.80.1/lib/girepository-1.0'
...
```
