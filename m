From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] [python-updates] 2025-05-18: Python 3.13
Date: Sat, 17 May 2025 22:55:57 +0000
Message-ID: <408185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408185
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bulk update run on the python package set.

- Jobset: https://hydra.lossy.network/jobset/nixpkgs/python-updates
- Eval reports: https://shells.darmstadt.ccc.de/~hexa/742.html

Questions? Join [#python:nixos.org](https://matrix.to/#/#python:nixos.org) on Matrix.

### Backed out

- Cython 3.1.0 (too early for the ecosystem)
- pip 25.1.0 (breaks pip-tools tests, because dependency resolution complexity exception)
- beautifulsoup 4.13 break django-compressor and thereby pretalx, pretix, healthchecks, weblate, seahub
- marshmallow 4.0 (required heavy patching for dataclasses-json, breaks platformio for example) #409223
- clldutils>3.22.0 (requires bibtexparser>2.0b4, which breaks e.g. scholarly and calibre-web)

### Known issues

- LLVM versions 15 and earlier break due to `pipes` battery removal

---
GitHub: https://github.com/NixOS/nixpkgs/pull/408185
base-commit: 4b927f15fbdd90f7b931be5cc36737e4ebb26acf
