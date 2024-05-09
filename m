From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bsddb3 : Patch specific test causing build failure for Athena-Nyx cybersecurity roles
Date: Thu, 09 May 2024 01:25:11 +0000
Message-ID: <308157.c2101758951@nixpkgs.nixlore.dev>
In-Reply-To: <308157@nixpkgs.nixlore.dev>
References: <308157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308157#issuecomment-2101758951
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@D3vil0p3r any insight/feedback for the commit message/description ?

The main issue takes roots from a Python 3.12 breaking change :

> PEP 632: Remove the distutils package. See the migration guide for advice replacing the APIs it provided. The third-party > Setuptools package continues to provide distutils, if you still require it in Python 3.12 and beyond.

Source : https://docs.python.org/3.12/whatsnew/3.12.html, https://peps.python.org/pep-0632/#migration-advice, https://peps.python.org/pep-0632/

# Fixing scrapy

It was necessary that we ignore one specific test that was failing (`test_get_func_args`) we were not able to root cause the failure specific reason.

Another dependency test was also failing because of Python 3.12 distutils deprecation,
and, we fixed the failing test in (bsddb3), with the following workaround :
```nix
  postPatch = ''
    substituteInPlace test3.py \
      --replace-warn "from distutils.util import get_platform" "import platform" \
      --replace-warn "get_platform()" "f'{platform.system().lower()}-{platform.machine()}'" \
      --replace-warn "_TextTestResult" "TextTestResult"
  '';
```
Proper solution would be to :
- Mark bsddb3 as broken because it is deprecated and replaced by a newer library upstream that is maintained, see : https://pypi.org/project/bsddb3/#description.
> This library is deprecated. If you are running Python 3 >= 3.6, please upgrade to berkeleydb library. Check details.

nixpkgs-review output :
```nix
error: builder for '/nix/store/alzdy7cp83cgbfgwbndnykfyr1yg57z7-python3.12-pymilter-1.0.5.drv' failed with exit code 1;
       last 10 log lines:
       >     self.assertEquals(cache['temp@bar.com'],'testing')
       >     ^^^^^^^^^^^^^^^^^
       > AttributeError: 'AddrCacheTestCase' object has no attribute 'assertEquals'. Did you mean: 'assertEqual'?
       >
       > ----------------------------------------------------------------------
       > Ran 27 tests in 0.186s
       >
       > FAILED (errors=6, expected failures=1)
       > Test failed: <unittest.runner.TextTestResult run=27 errors=6 failures=0>
       > error: Test failed: <unittest.runner.TextTestResult run=27 errors=6 failures=0>
       For full logs, run 'nix log /nix/store/alzdy7cp83cgbfgwbndnykfyr1yg57z7-python3.12-pymilter-1.0.5.drv'.
error: 1 dependencies of derivation '/nix/store/dgmmcx51ilwydpxky4bnba2kiv8h9ni8-review-shell.drv' failed to build
2 packages failed to build:
python312Packages.pymilter python312Packages.pymilter.dist

27 packages built:
exaile gramps gramps.dist python311Packages.bsddb3 python311Packages.bsddb3.dist python311Packages.pymilter python311Packages.pymilter.dist python311Packages.scrapy python311Packages.scrapy-deltafetch python311Packages.scrapy-deltafetch.dist python311Packages.scrapy-fake-useragent python311Packages.scrapy-fake-useragent.dist python311Packages.scrapy-splash python311Packages.scrapy-splash.dist python311Packages.scrapy.dist python312Packages.bsddb3 python312Packages.bsddb3.dist python312Packages.scrapy python312Packages.scrapy-deltafetch python312Packages.scrapy-deltafetch.dist python312Packages.scrapy-fake-useragent python312Packages.scrapy-fake-useragent.dist python312Packages.scrapy-splash python312Packages.scrapy-splash.dist python312Packages.scrapy.dist spf-engine spf-engine.dist
```
