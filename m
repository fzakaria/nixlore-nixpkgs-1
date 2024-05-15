From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cdemu: updates, fixes and build simplification
Date: Wed, 15 May 2024 09:17:44 +0000
Message-ID: <311780.rc1601277931@nixpkgs.nixlore.dev>
In-Reply-To: <311780.rc1601133029@nixpkgs.nixlore.dev>
References: <311780@nixpkgs.nixlore.dev> <311780.rc1601133029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311780#discussion_r1601277931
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

Turns out, that `buildPythonApplication` with `pyproject = false` has the same behavior as `mkDerivation` with `wrapPython`.

- we've still got double-wrapping from `wrapGAppsHook`
- the resulting binary still doesn't find its path:

I think I'll merge this as is for now. We can improve in a separate PR. Maybe that's also a bug with wrapPython? Is that supposed to pick up buildInputs?
```nix
{ fetchurl, python3Packages, cmake, pkg-config, intltool, wrapGAppsNoGuiHook }:
python3Packages.buildPythonApplication rec {
  version = "3.2.5";
  pname = "cdemu-client";
  src = fetchurl {
    url = "mirror://sourceforge/cdemu/${pname}-${version}.tar.xz";
    hash = "sha256-py2F61v8vO0BCM18GCflAiD48deZjbMM6wqoCDZsOd8=";
  };
  pyproject = false;
  nativeBuildInputs = [ cmake pkg-config intltool wrapGAppsNoGuiHook ];
  buildInputs = with python3Packages; [ dbus-python pygobject3 ];
}
```
```console
± ./result/bin/cdemu status
Traceback (most recent call last):
  File "/nix/store/r0rkqb7zv750k4jckpj4cys3nl07jqql-cdemu-client-3.2.5/bin/..cdemu-wrapped-wrapped", line 33, in <module>
    import gi
ModuleNotFoundError: No module named 'gi'
```
