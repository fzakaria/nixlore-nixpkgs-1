From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kinparse: unstable 2019-12-18 -> 1.2.3
Date: Sun, 25 May 2025 21:39:03 +0000
Message-ID: <410868.c2908099407@nixpkgs.nixlore.dev>
In-Reply-To: <410868@nixpkgs.nixlore.dev>
References: <410868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410868#issuecomment-2908099407
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sarahec the tests are failling due to path resolution. The `parse_netlist` function can take multiple types including file, string, and path (as string). Since reading as file, and opening it fails, it consider we have given a raw string, and such tries to parse the path as the netlist itself.

Patching the path to absolute make the complete suite pass!

```nix
  preCheck = ''
    substituteInPlace tests/test_kinparse.py \
      --replace-fail "data/" "$src/tests/data/"
  '';
```
```console
============================= test session starts ==============================
platform linux -- Python 3.13.3, pytest-8.3.5, pluggy-1.5.0
rootdir: /build/source
configfile: tox.ini
collected 8 items                                                              

tests/test_kinparse.py ........                                          [100%]

============================== 8 passed in 10.04s ==============================
```
