From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.{jax,jaxlib}: 0.4.28 -> 0.4.38; use jaxlib-bin by default
Date: Wed, 11 Dec 2024 09:15:16 +0000
Message-ID: <363130.c2535267946@nixpkgs.nixlore.dev>
In-Reply-To: <363130@nixpkgs.nixlore.dev>
References: <363130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363130#issuecomment-2535267946
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to "build" `jaxlib` with `cudaSupport` enabled gives:
```
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: jaxlib jaxlib.cpu_feature_guard jaxlib.xla_client
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1324, in _find_and_load_unlocked
ModuleNotFoundError: No module named 'jaxlib.cpu_feature_guard'
```
