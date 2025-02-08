From: "thibaultmol" <thibaultmol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3{9,10}: build python3{9,10}-doc error
Date: Sat, 08 Feb 2025 21:44:16 +0000
Message-ID: <380291.c2645954906@nixpkgs.nixlore.dev>
In-Reply-To: <380291@nixpkgs.nixlore.dev>
References: <380291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380291#issuecomment-2645954906
X-GitHub-Login: thibaultmol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i tried both 3.9 and 3.10 and both result in
```
error: builder for '/nix/store/pm2kvlj6kb08basmba4fbxscgyms89f2-python3.10-3.10.16-doc.drv' failed with exit code 2;
       last 25 log lines:
       >   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
       >   File "<frozen importlib._bootstrap_external>", line 999, in exec_module
       >   File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
       >   File "/build/Python-3.10.16/Doc/tools/extensions/pyspecific.py", line 30, in <module>
       >     from sphinx.util import status_iterator, logging
       > ImportError: cannot import name 'status_iterator' from 'sphinx.util' (/nix/store/c6svizg7rcsi02khhlw2rd30z7ljwi2w-python3.12-sphinx-8.1.3/lib/python3.12/site-packages/sphinx/util/__init__.py)
       >
       > The above exception was the direct cause of the following exception:
       >
       > Traceback (most recent call last):
       >   File "/nix/store/c6svizg7rcsi02khhlw2rd30z7ljwi2w-python3.12-sphinx-8.1.3/lib/python3.12/site-packages/sphinx/cmd/build.py", line 496, in build_main
       >     app = Sphinx(
       >           ^^^^^^^
       >   File "/nix/store/c6svizg7rcsi02khhlw2rd30z7ljwi2w-python3.12-sphinx-8.1.3/lib/python3.12/site-packages/sphinx/application.py", line 256, in __init__
       >     self.setup_extension(extension)
       >   File "/nix/store/c6svizg7rcsi02khhlw2rd30z7ljwi2w-python3.12-sphinx-8.1.3/lib/python3.12/site-packages/sphinx/application.py", line 437, in setup_extension
       >     self.registry.load_extension(self, extname)
       >   File "/nix/store/c6svizg7rcsi02khhlw2rd30z7ljwi2w-python3.12-sphinx-8.1.3/lib/python3.12/site-packages/sphinx/registry.py", line 456, in load_extension
       >     raise ExtensionError(__('Could not import extension %s') % extname,
       > sphinx.errors.ExtensionError: Could not import extension pyspecific (exception: cannot import name 'status_iterator' from 'sphinx.util' (/nix/store/c6svizg7rcsi02khhlw2rd30z7ljwi2w-python3.12-sphinx-8.1.3/lib/python3.12/site-packages/sphinx/util/__init__.py))
       >
       > Extension error:
       > Could not import extension pyspecific (exception: cannot import name 'status_iterator' from 'sphinx.util' (/nix/store/c6svizg7rcsi02khhlw2rd30z7ljwi2w-python3.12-sphinx-8.1.3/lib/python3.12/site-packages/sphinx/util/__init__.py))
       For full logs, run 'nix log /nix/store/pm2kvlj6kb08basmba4fbxscgyms89f2-python3.10-3.10.16-doc.drv'.
error: 1 dependencies of derivation '/nix/store/p675zmkxnxn8wck8v2mv4yvpsn4v864n-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/34rpkcgpx8cni7vkh7cqbz79sh22shpa-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hkndsn5h9k1kk78qv56qfchc6axikdqg-nixos-system-Framework-THIB-25.05.20250208.a79cfe0.drv' failed to build
```
