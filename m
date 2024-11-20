From: "jimmythedog" <jimmythedog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeCAD cannot install its dependencies on startup
Date: Wed, 20 Nov 2024 09:30:52 +0000
Message-ID: <357182.c2488018326@nixpkgs.nixlore.dev>
In-Reply-To: <357182@nixpkgs.nixlore.dev>
References: <357182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357182#issuecomment-2488018326
X-GitHub-Login: jimmythedog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I modify `~/.local/share/FreeCAD/Mod/InventorLoader/./InitGui.py`
``` diff
15c15
<               subprocess.call(u"\"%s\" -m pip install \"%s\"" %(python, module))
---
>               subprocess.call([python, "-m", "pip", "install", module])
```
I now get the following in my `bash` console:
```
FreeCAD 1.0.0, Libs: 1.0.0RC2RUnknown
(C) 2001-2024 FreeCAD contributors
FreeCAD is free and open-source software licensed under the terms of LGPL2+ license.

Sheet Metal workbench loaded
(kf.windowsystem) Could not find any platform plugin
Processing ~/.local/share/FreeCAD/Mod/InventorLoader/libs/olefile-0.46.zip
  Installing build dependencies ... done
  ... [snipped]
Successfully built olefile
Installing collected packages: olefile
ERROR: Could not install packages due to an OSError: [Errno 30] Read-only file system: '/nix/store/8q1dhgdbpsss30hd9zc1m92d1bgbfwnl-python3-3.12.7-env/lib/python3.12/site-packages/olefile'

During initialization the error "No module named 'olefile'" occurred in ~/.local/share/FreeCAD/Mod/InventorLoader/./InitGui.py
Please look into the log file for further information
```
Thoughts (please bear in mind that I am in no way a python expert! , nor nix, come to that!):
1. Is the original error down to `subprocess.call()` parsing the whole of the single string arg as the actual command?
2. Is the problem down to my `python` env? (`$ python --version -> Python 3.12.7`)
```
{
  ...
  environment.systemPackages = with pkgs; [
    ...
    (python3.withPackages (ps: with ps; [ pip ])) # https://nixos.wiki/wiki/Python
    ...
  ];
  ...
}

```
