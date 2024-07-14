From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: emojione
Date: Sun, 14 Jul 2024 21:15:09 +0000
Message-ID: <326959.c2227484704@nixpkgs.nixlore.dev>
In-Reply-To: <326959@nixpkgs.nixlore.dev>
References: <326959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326959#issuecomment-2227484704
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error in logs from `scfbuild`:
```
scfbuild -c scfbuild.yml -o build/EmojiOneColor-SVGinOT.ttf --font-version="1.4"
scfbuild -c scfbuild-osx.yml -o build/EmojiOneColor-SVGinOT-OSX.ttf --font-version="1.4"
Traceback (most recent call last):
  File "/nix/store/ypqis4mag1g2015j9zm4rfq0xa12q48m-scfbuild-2.0.0/bin/.scfbuild-wrapped", line 15, in <module>
    from scfbuild.main import main
  File "/nix/store/ypqis4mag1g2015j9zm4rfq0xa12q48m-scfbuild-2.0.0/lib/python3.12/site-packages/scfbuild/main.py", line 18, in <module>
    from .builder import Builder
  File "/nix/store/ypqis4mag1g2015j9zm4rfq0xa12q48m-scfbuild-2.0.0/lib/python3.12/site-packages/scfbuild/builder.py", line 14, in <module>
    from distutils.version import LooseVersion
ModuleNotFoundError: No module named 'distutils'
Traceback (most recent call last):
  File "/nix/store/ypqis4mag1g2015j9zm4rfq0xa12q48m-scfbuild-2.0.0/bin/.scfbuild-wrapped", line 15, in <module>
    from scfbuild.main import main
  File "/nix/store/ypqis4mag1g2015j9zm4rfq0xa12q48m-scfbuild-2.0.0/lib/python3.12/site-packages/scfbuild/main.py", line 18, in <module>
    from .builder import Builder
  File "/nix/store/ypqis4mag1g2015j9zm4rfq0xa12q48m-scfbuild-2.0.0/lib/python3.12/site-packages/scfbuild/builder.py", line 14, in <module>
    from distutils.version import LooseVersion
ModuleNotFoundError: No module named 'distutils'
make: *** [Makefile:102: build/EmojiOneColor-SVGinOT.ttf] Error 1
make: *** Waiting for unfinished jobs....
make: *** [Makefile:105: build/EmojiOneColor-SVGinOT-OSX.ttf] Error 1
```
Upstream maintenance status for this is quite questionable, current repo for `emojione` is archived since 2018:
https://github.com/13rac1/emojione-color-font

> This repository has been archived by the owner on Nov 10, 2018. It is now read-only.
> End of Life. Switch to https://github.com/eosrei/twemoji-color-font

It is a 20 min build on hydra for resulting fonts that are unlikely to ever change.

Fix for `scfbuild` is pretty easy - just patching distutils part and add `looseversion` to dependencies (or even remove that check altogether because fonttools version in nixpkgs has been over 2.5 for years):
```diff
diff --git a/scfbuild/builder.py b/scfbuild/builder.py
index 6f023b8..7ba811e 100644
--- a/scfbuild/builder.py
+++ b/scfbuild/builder.py
@@ -11,7 +11,7 @@ import os
 import sys
 import tempfile
 import time
-from distutils.version import LooseVersion
+from looseversion import LooseVersion
 import xml.etree.ElementTree as ET

 import fontTools
```
But considering it is archived it may be better to either drop both (as nothing else seem to depend on `scfbuild`) or switch to release tarball similar to `twemoji-color-font`:
https://github.com/NixOS/nixpkgs/issues/97871
