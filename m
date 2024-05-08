From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python31{1,2}Packages.{comicon,mandown}: unbreak -- relax deps
Date: Wed, 08 May 2024 20:44:47 +0000
Message-ID: <310176.c2101405039@nixpkgs.nixlore.dev>
In-Reply-To: <310176@nixpkgs.nixlore.dev>
References: <310176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310176#issuecomment-2101405039
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds fine, but it produces a runtime import error:
```console
$ results/comic-mandown/bin/mandown-gui 
Traceback (most recent call last):
  File "/nix/store/9xra83rr46ff3n5n78623kswfyc89qlp-python3.11-mandown-1.7.0/bin/.mandown-gui-wrapped", line 6, in <module>
    from mandown.ui.ui import main
  File "/nix/store/br2n23z4lh2kgv2ka88cp6zvqya9czwv-python3.12-mandown-1.7.0/lib/python3.12/site-packages/mandown/__init__.py", line 1, in <module>
    from .api import (
  File "/nix/store/br2n23z4lh2kgv2ka88cp6zvqya9czwv-python3.12-mandown-1.7.0/lib/python3.12/site-packages/mandown/api.py", line 7, in <module>
    import comicon
  File "/nix/store/nbmp31qdzaszwi0m466c8jb4igccl2vr-python3.12-comicon-1.0.1/lib/python3.12/site-packages/comicon/__init__.py", line 1, in <module>
    from .api import convert, convert_progress
  File "/nix/store/nbmp31qdzaszwi0m466c8jb4igccl2vr-python3.12-comicon-1.0.1/lib/python3.12/site-packages/comicon/api.py", line 5, in <module>
    from .inputs import create_cir_progress
  File "/nix/store/nbmp31qdzaszwi0m466c8jb4igccl2vr-python3.12-comicon-1.0.1/lib/python3.12/site-packages/comicon/inputs/__init__.py", line 5, in <module>
    from . import cbz, cir, epub, pdf
  File "/nix/store/nbmp31qdzaszwi0m466c8jb4igccl2vr-python3.12-comicon-1.0.1/lib/python3.12/site-packages/comicon/inputs/cbz.py", line 7, in <module>
    from lxml import etree
ImportError: cannot import name 'etree' from 'lxml' (/nix/store/p3gxjs6aqph6z20vj2pyblys0nkyg8g1-python3.12-lxml-5.1.0/lib/python3.12/site-packages/lxml/__init__.py)
```
