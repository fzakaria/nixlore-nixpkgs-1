From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bsddb3 : Patch specific test causing build failure for Athena-Nyx cybersecurity roles
Date: Thu, 09 May 2024 22:25:27 +0000
Message-ID: <308157.c2103524078@nixpkgs.nixlore.dev>
In-Reply-To: <308157@nixpkgs.nixlore.dev>
References: <308157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308157#issuecomment-2103524078
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper seems to use Python3.11 but it should use I believe Python 3.12 by default, hmm not sure what change could fix this :
```nix
[nix-shell:~/.cache/nixpkgs-review/pr-308157-3]$ python3.12
Python 3.12.3 (main, Apr  9 2024, 08:09:14) [GCC 13.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import scrapy
>>> 

[nix-shell:~/.cache/nixpkgs-review/pr-308157-3]$ scrapy
Traceback (most recent call last):
  File "/nix/store/ymc3plk4lz8qidcxldq8ags2j9c5r8f1-python3.11-scrapy-2.11.1/bin/.scrapy-wrapped", line 6, in <module>
    from scrapy.cmdline import execute
  File "/nix/store/9dxxyr1ajxgfk4xw5n7jmfhmipjycsmi-python3.12-scrapy-2.11.1/lib/python3.12/site-packages/scrapy/__init__.py", line 12, in <module>
    from scrapy.http import FormRequest, Request
  File "/nix/store/9dxxyr1ajxgfk4xw5n7jmfhmipjycsmi-python3.12-scrapy-2.11.1/lib/python3.12/site-packages/scrapy/http/__init__.py", line 10, in <module>
    from scrapy.http.request.form import FormRequest
  File "/nix/store/9dxxyr1ajxgfk4xw5n7jmfhmipjycsmi-python3.12-scrapy-2.11.1/lib/python3.12/site-packages/scrapy/http/request/form.py", line 11, in <module>
    from lxml.html import (
  File "/nix/store/p3gxjs6aqph6z20vj2pyblys0nkyg8g1-python3.12-lxml-5.1.0/lib/python3.12/site-packages/lxml/html/__init__.py", line 49, in <module>
    from .. import etree
ImportError: cannot import name 'etree' from 'lxml' (/nix/store/p3gxjs6aqph6z20vj2pyblys0nkyg8g1-python3.12-lxml-5.1.0/lib/python3.12/site-packages/lxml/__init__.py)
```
