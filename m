From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: selenium-wire
Date: Fri, 02 Aug 2024 13:39:17 +0000
Message-ID: <330309.c2265427525@nixpkgs.nixlore.dev>
In-Reply-To: <330309@nixpkgs.nixlore.dev>
References: <330309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330309#issuecomment-2265427525
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra build:
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.python311Packages.selenium-wire.x86_64-linux
https://hydra.nixos.org/build/267676816

Error:
```text
____________ ERROR collecting tests/seleniumwire/test_webdriver.py _____________
ImportError while importing test module '/build/source/tests/seleniumwire/test_webdriver.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/747rhv8hh2w8kqwyni7jcfqzxpldxxcv-python3-3.11.9/lib/python3.11/importlib/__init__.py:126: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/seleniumwire/test_webdriver.py:6: in <module>
    from seleniumwire.webdriver import Chrome, ChromeOptions, Firefox
seleniumwire/webdriver.py:28: in <module>
    from seleniumwire import backend, utils
seleniumwire/backend.py:4: in <module>
    from seleniumwire.server import MitmProxy
seleniumwire/server.py:5: in <module>
    from seleniumwire.handler import InterceptRequestHandler
seleniumwire/handler.py:5: in <module>
    from seleniumwire import har
seleniumwire/har.py:11: in <module>
    from seleniumwire.thirdparty.mitmproxy import connections
seleniumwire/thirdparty/mitmproxy/connections.py:10: in <module>
    from seleniumwire.thirdparty.mitmproxy.net import tls, tcp
seleniumwire/thirdparty/mitmproxy/net/tls.py:15: in <module>
    import seleniumwire.thirdparty.mitmproxy.options
seleniumwire/thirdparty/mitmproxy/options.py:5: in <module>
    from seleniumwire.thirdparty.mitmproxy import optmanager
seleniumwire/thirdparty/mitmproxy/optmanager.py:9: in <module>
    import blinker._saferef
E   ModuleNotFoundError: No module named 'blinker._saferef'
```
Similar issue:
https://github.com/seleniumbase/SeleniumBase/issues/2782
suggests it's an issue from update of `blinker` (`1.7.0`+):
https://github.com/NixOS/nixpkgs/commit/4d6b4d46cdaeb56d2058443726c408a0f0ce558c

Repo for this package is archived, so upstream fixes are unlikely:
https://github.com/wkeeling/selenium-wire
> Selenium Wire is no longer being maintained. Thank you for your support and all your contributions.
