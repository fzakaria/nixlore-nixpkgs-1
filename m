From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildMozillaMach: icu and distutils build fixes
Date: Sat, 29 Jun 2024 09:27:43 +0000
Message-ID: <322905.c2198062265@nixpkgs.nixlore.dev>
In-Reply-To: <322905@nixpkgs.nixlore.dev>
References: <322905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322905#issuecomment-2198062265
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`firefox-esr` doesn't build for me with this PR:
```
 1:22.31 make: Leaving directory '/build/firefox-115.12.0/objdir'
Running "pip check" to verify compatibility between the system Python and the "mach" site.
Running "pip check" to verify compatibility between the system Python and the "common" site.
Site not up-to-date reason: "/build/firefox-115.12.0/objdir/_virtualenvs/common" does not exist
Traceback (most recent call last):
  File "/build/firefox-115.12.0/./build/pgo/profileserver.py", line 19, in <module>
    from mozrunner import CLI, FirefoxRunner
  File "/build/firefox-115.12.0/testing/mozbase/mozrunner/mozrunner/__init__.py", line 6, in <module>
    import mozrunner.base
  File "/build/firefox-115.12.0/testing/mozbase/mozrunner/mozrunner/base/__init__.py", line 6, in <module>
    from .browser import BlinkRuntimeRunner, GeckoRuntimeRunner
  File "/build/firefox-115.12.0/testing/mozbase/mozrunner/mozrunner/base/browser.py", line 11, in <module>
    from ..application import DefaultContext, FirefoxContext
  File "/build/firefox-115.12.0/testing/mozbase/mozrunner/mozrunner/application.py", line 8, in <module>
    from distutils.spawn import find_executable
ModuleNotFoundError: No module named 'distutils'
```
