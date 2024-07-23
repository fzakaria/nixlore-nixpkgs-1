From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.cryptography: 42.0.8 -> 43.0.0
Date: Tue, 23 Jul 2024 05:23:17 +0000
Message-ID: <328927.c2244277354@nixpkgs.nixlore.dev>
In-Reply-To: <328927@nixpkgs.nixlore.dev>
References: <328927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328927#issuecomment-2244277354
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 3a6026ad2368c9f214eae6856c0eb7fb013e1577 `python312Packages.cryptography: 42.0.8 -> 43.0.0` broke `python3Packages.pypdf` on `staging` as:
```
$ nix build --no-link -f. python3Packages.pypdf
...
Executing pytestCheckPhase
ImportError while loading conftest '/build/source/tests/conftest.py'.
tests/__init__.py:10: in <module>
    from pypdf.generic import DictionaryObject, IndirectObject
pypdf/__init__.py:10: in <module>
    from ._crypt_providers import crypt_provider
pypdf/_crypt_providers/__init__.py:31: in <module>
    from pypdf._crypt_providers._cryptography import (
pypdf/_crypt_providers/_cryptography.py:32: in <module>
    from cryptography.hazmat.primitives.ciphers.algorithms import AES, ARC4
/nix/store/v48fsv79wn0bm3rvqk7vv2b6sw8hqi8s-python3.12-cryptography-43.0.0/lib/python3.12/site-packages/cryptography/utils.py:70: in __getattr__
    warnings.warn(obj.message, obj.warning_class, stacklevel=2)
E   cryptography.utils.CryptographyDeprecationWarning: ARC4 has been moved to cryptography.hazmat.decrepit.ciphers.algorithms.ARC4 and will be removed from this module in 48.0.0.
```
