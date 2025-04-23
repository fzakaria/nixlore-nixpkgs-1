From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woob: fix build by adding rich to pythonRelaxDeps
Date: Wed, 23 Apr 2025 23:25:39 +0000
Message-ID: <401249.r2788911773@nixpkgs.nixlore.dev>
In-Reply-To: <401249@nixpkgs.nixlore.dev>
References: <401249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401249#pullrequestreview-2788911773
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

:+1: change LGTM
:+1: commit LGTM
:x: woob CLI doesn't seem to work (see below)
:shrug: I'm not sure what feature(s) of KMyMoney rely on woob (and maybe by extension on rich), so I'm not sure how to test that use.

:shipit: Not worse than not building, so ship it!

Did the `woob` CLI work before the rich version bump? It doesn't seem to work with this change.
```
[nix-shell:~/.cache/nixpkgs-review/pr-401249]$ woob
usage: woob [--version] <command> [<args>]

Use one of this commands:
   bands           (unable to load: No module named 'woob_applications')
   bank            (unable to load: No module named 'woob_applications')
   bill            (unable to load: No module named 'woob_applications')
   books           (unable to load: No module named 'woob_applications')
   bugtracker      (unable to load: No module named 'woob_applications')
   calendar        (unable to load: No module named 'woob_applications')
   cinema          (unable to load: No module named 'woob_applications')
   cli             (unable to load: No module named 'woob_applications')
   config          (unable to load: No module named 'woob_applications')
   contentedit     (unable to load: No module named 'woob_applications')
   dating          (unable to load: No module named 'woob_applications')
   debug           (unable to load: No module named 'woob_applications')
   gallery         (unable to load: No module named 'woob_applications')
   gauge           (unable to load: No module named 'woob_applications')
   geolocip        (unable to load: No module named 'woob_applications')
   housing         (unable to load: No module named 'woob_applications')
   job             (unable to load: No module named 'woob_applications')
   lyrics          (unable to load: No module named 'woob_applications')
   money           (unable to load: No module named 'woob_applications')
   msg             (unable to load: No module named 'woob_applications')
   parcel          (unable to load: No module named 'woob_applications')
   paste           (unable to load: No module named 'woob_applications')
   pricecompare    (unable to load: No module named 'woob_applications')
   radio           (unable to load: No module named 'woob_applications')
   recipes         (unable to load: No module named 'woob_applications')
   repos           (unable to load: No module named 'woob_applications')
   rpg             (unable to load: No module named 'woob_applications')
   shop            (unable to load: No module named 'woob_applications')
   smtp            (unable to load: No module named 'woob_applications')
   subtitles       (unable to load: No module named 'woob_applications')
   torrent         (unable to load: No module named 'woob_applications')
   translate       (unable to load: No module named 'woob_applications')
   travel          (unable to load: No module named 'woob_applications')
   video           (unable to load: No module named 'woob_applications')
   weather         (unable to load: No module named 'woob_applications')

For more information about a command, use:
   $ man woob-<command>
or
   $ woob <command> --help

[nix-shell:~/.cache/nixpkgs-review/pr-401249]$ woob video --help
Traceback (most recent call last):
  File "/nix/store/462gxwbsjw8dbx27as3b0g0fln6jlr0b-python3.13-woob-3.6/lib/python3.13/site-packages/woob/launcher.py", line 52, in load_app
    app_module = importlib.import_module("woob.applications.%s" % app)
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/fqm9bqqlmaqqr02qbalm1bazp810qfiw-python3-3.12.9/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/462gxwbsjw8dbx27as3b0g0fln6jlr0b-python3.13-woob-3.6/lib/python3.13/site-packages/woob/applications/video/__init__.py", line 19, in <module>
    from .video import AppVideo
  File "/nix/store/462gxwbsjw8dbx27as3b0g0fln6jlr0b-python3.13-woob-3.6/lib/python3.13/site-packages/woob/applications/video/video.py", line 28, in <module>
    from woob.tools.application.repl import ReplApplication, defaultcount
  File "/nix/store/462gxwbsjw8dbx27as3b0g0fln6jlr0b-python3.13-woob-3.6/lib/python3.13/site-packages/woob/tools/application/repl.py", line 33, in <module>
    from woob.core import CallErrors
  File "/nix/store/462gxwbsjw8dbx27as3b0g0fln6jlr0b-python3.13-woob-3.6/lib/python3.13/site-packages/woob/core/__init__.py", line 21, in <module>
    from .woob import Woob, WoobBase
  File "/nix/store/462gxwbsjw8dbx27as3b0g0fln6jlr0b-python3.13-woob-3.6/lib/python3.13/site-packages/woob/core/woob.py", line 32, in <module>
    from woob.core.repositories import Repositories, IProgress, PrintProgress
  File "/nix/store/462gxwbsjw8dbx27as3b0g0fln6jlr0b-python3.13-woob-3.6/lib/python3.13/site-packages/woob/core/repositories.py", line 40, in <module>
    from woob.browser.browsers import Browser
  File "/nix/store/462gxwbsjw8dbx27as3b0g0fln6jlr0b-python3.13-woob-3.6/lib/python3.13/site-packages/woob/browser/__init__.py", line 18, in <module>
    from .browsers import (
  File "/nix/store/462gxwbsjw8dbx27as3b0g0fln6jlr0b-python3.13-woob-3.6/lib/python3.13/site-packages/woob/browser/browsers.py", line 60, in <module>
    from .pages import NextPage
  File "/nix/store/462gxwbsjw8dbx27as3b0g0fln6jlr0b-python3.13-woob-3.6/lib/python3.13/site-packages/woob/browser/pages.py", line 38, in <module>
    from woob.browser.filters.base import _Filter
  File "/nix/store/462gxwbsjw8dbx27as3b0g0fln6jlr0b-python3.13-woob-3.6/lib/python3.13/site-packages/woob/browser/filters/base.py", line 20, in <module>
    import lxml.html
  File "/nix/store/80xkgwm3dwb55jffj3g7d7m2hvn9y2k0-python3.13-lxml-5.3.1/lib/python3.13/site-packages/lxml/html/__init__.py", line 49, in <module>
    from .. import etree
ImportError: cannot import name 'etree' from 'lxml' (/nix/store/80xkgwm3dwb55jffj3g7d7m2hvn9y2k0-python3.13-lxml-5.3.1/lib/python3.13/site-packages/lxml/__init__.py)

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/4rnk29d629j465mxnvldnnfi01vmlnl8-python3.12-woob-3.6/bin/.woob-wrapped", line 9, in <module>
    sys.exit(Launcher.run())
             ^^^^^^^^^^^^^^
  File "/nix/store/462gxwbsjw8dbx27as3b0g0fln6jlr0b-python3.13-woob-3.6/lib/python3.13/site-packages/woob/launcher.py", line 106, in run
    return cls.run_app(sys.argv[1], sys.argv[2:])
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/462gxwbsjw8dbx27as3b0g0fln6jlr0b-python3.13-woob-3.6/lib/python3.13/site-packages/woob/launcher.py", line 60, in run_app
    app_class = cls.load_app(app)
                ^^^^^^^^^^^^^^^^^
  File "/nix/store/462gxwbsjw8dbx27as3b0g0fln6jlr0b-python3.13-woob-3.6/lib/python3.13/site-packages/woob/launcher.py", line 54, in load_app
    app_module = importlib.import_module("woob_applications.%s" % app)
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/fqm9bqqlmaqqr02qbalm1bazp810qfiw-python3-3.12.9/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1310, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1324, in _find_and_load_unlocked
ModuleNotFoundError: No module named 'woob_applications'
```
(Though if no NixPkgs users use the woob CLI that doesn't matter, I guess? Not sure whether we should ship it as just the library without the executable then, though.)

Reviewed-by: das-g <das-g@users.noreply.github.com>
