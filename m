From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: couchdb3
Date: Sat, 27 Jul 2024 19:56:56 +0000
Message-ID: <330281.c2254239841@nixpkgs.nixlore.dev>
In-Reply-To: <330281@nixpkgs.nixlore.dev>
References: <330281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330281#issuecomment-2254239841
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error from `spidermonkey_91` dependency:
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.spidermonkey_91.x86_64-linux
https://hydra.nixos.org/build/265215129
```text
configure flags: --prefix=/nix/store/p9q8b224jaz5aiqh217bda1n2smyk5wk-spidermonkey-91.13.0 --with-intl-api --with-system-icu --with-system-nspr --with-system-zlib --enable-optimize --enable-readline --enable-release --enable-shared-js --disable-debug --disable-jemalloc --disable-strip --disable-tests --host=x86_64-unknown-linux-gnu --target=x86_64-unknown-linux-gnu
/build/firefox-91.13.0/python/mozbuild/mozbuild/configure/__init__.py:915: SyntaxWarning: invalid escape sequence '\.'
  RE_MODULE = re.compile("^[a-zA-Z0-9_\.]+$")
Traceback (most recent call last):
  File "/build/firefox-91.13.0/obj/../js/src/../../configure.py", line 22, in <module>
    from mozbuild.configure import (
  File "/build/firefox-91.13.0/python/mozbuild/mozbuild/configure/__init__.py", line 13, in <module>
    from six.moves import builtins as __builtin__
ModuleNotFoundError: No module named 'six.moves'
```
Relevant commit from fedora (where previous patch for it comes from):
https://src.fedoraproject.org/rpms/mozjs91/c/8a18628bc2df64c5c8421e0c868ebe420de641b5
suggests that it does not work with python 3.12 and should probably pin to python 3.11.
