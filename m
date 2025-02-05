From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freeipa: 4.12.1 -> 4.12.3
Date: Wed, 05 Feb 2025 23:14:00 +0000
Message-ID: <379713.c2638242529@nixpkgs.nixlore.dev>
In-Reply-To: <379713@nixpkgs.nixlore.dev>
References: <379713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379713#issuecomment-2638242529
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is what happens with freeipa 4.12.1 in nixpkgs fyi:
```
$ ipa
/nix/store/0i9mq9ms5l6lb3qdm2syhxb8drhk1m5m-freeipa-4.12.1/lib/python3.12/site-packages/ipalib/constants.py:384: CryptographyDeprecationWarning: TripleDES has been moved to cryptography.hazmat.decrepit.ciphers.algorithms.TripleDES and will be removed from cryptography.hazmat.primitives.ciphers.algorithms in 48.0.0.
  if backend.cipher_supported(algorithms.TripleDES(b"\x00" * 8),
Traceback (most recent call last):
  File "/nix/store/0i9mq9ms5l6lb3qdm2syhxb8drhk1m5m-freeipa-4.12.1/bin/.ipa-wrapped", line 28, in <module>
    from ipaclient.__main__ import main
  File "/nix/store/0i9mq9ms5l6lb3qdm2syhxb8drhk1m5m-freeipa-4.12.1/lib/python3.12/site-packages/ipaclient/__main__.py", line 7, in <module>
    from ipalib import api, cli
  File "/nix/store/0i9mq9ms5l6lb3qdm2syhxb8drhk1m5m-freeipa-4.12.1/lib/python3.12/site-packages/ipalib/__init__.py", line 921, in <module>
    from ipalib.frontend import Command, LocalOrRemote, Updater
  File "/nix/store/0i9mq9ms5l6lb3qdm2syhxb8drhk1m5m-freeipa-4.12.1/lib/python3.12/site-packages/ipalib/frontend.py", line 31, in <module>
    from ipalib.parameters import create_param, Param, Str, Flag
  File "/nix/store/0i9mq9ms5l6lb3qdm2syhxb8drhk1m5m-freeipa-4.12.1/lib/python3.12/site-packages/ipalib/parameters.py", line 125, in <module>
    from ipalib.x509 import (
  File "/nix/store/0i9mq9ms5l6lb3qdm2syhxb8drhk1m5m-freeipa-4.12.1/lib/python3.12/site-packages/ipalib/x509.py", line 94, in <module>
    class IPACertificate(crypto_x509.Certificate):
TypeError: type 'cryptography.hazmat.bindings._rust.x509.Certificate' is not an acceptable base type
```
