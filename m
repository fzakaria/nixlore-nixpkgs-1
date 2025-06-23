From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quodlibet: 4.6.0-unstable-2024-08-08 -> 4.7.1
Date: Mon, 23 Jun 2025 10:42:31 +0000
Message-ID: <419217.c2995911762@nixpkgs.nixlore.dev>
In-Reply-To: <419217@nixpkgs.nixlore.dev>
References: <419217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419217#issuecomment-2995911762
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amadejkastelic Since you created the build fix PR for quodlibet, are you interested in helping me out with this PR? After https://github.com/quodlibet/quodlibet/commit/e2502051052d012355cb25d808b6ae58dde37738 I get an install failure and I'm confused about the Python packaging anyway :) :

EDIT: Found a workaround, see update commit. Still would appreciate a better way if it exists.
```
error: builder for '/nix/store/c070h59qch22wg2v1b48l1nl1snbifna-quodlibet-4.7.1.drv' failed with exit code 1;
       last 25 log lines:
       > Traceback (most recent call last):
       >   File "<frozen runpy>", line 198, in _run_module_as_main
       >   File "<frozen runpy>", line 88, in _run_code
       >   File "/nix/store/pyc7xg0bbhhym6751zbfws1j0y3i0wl7-python3.13-installer-0.7.0/lib/python3.13/site-packages/installer/__main__.py", line 98, in <module>
       >     _main(sys.argv[1:], "python -m installer")
       >     ~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/pyc7xg0bbhhym6751zbfws1j0y3i0wl7-python3.13-installer-0.7.0/lib/python3.13/site-packages/installer/__main__.py", line 94, in _main
       >     installer.install(source, destination, {})
       >     ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/pyc7xg0bbhhym6751zbfws1j0y3i0wl7-python3.13-installer-0.7.0/lib/python3.13/site-packages/installer/_core.py", line 109, in install
       >     record = destination.write_file(
       >         scheme=scheme,
       >     ...<2 lines>...
       >         is_executable=is_executable,
       >     )
       >   File "/nix/store/pyc7xg0bbhhym6751zbfws1j0y3i0wl7-python3.13-installer-0.7.0/lib/python3.13/site-packages/installer/destinations.py", line 203, in write_file
       >     return self.write_to_fs(
       >            ~~~~~~~~~~~~~~~~^
       >         scheme, path_, stream_with_different_shebang, is_executable
       >         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >     )
       >     ^
       >   File "/nix/store/pyc7xg0bbhhym6751zbfws1j0y3i0wl7-python3.13-installer-0.7.0/lib/python3.13/site-packages/installer/destinations.py", line 167, in write_to_fs
       >     raise FileExistsError(message)
       > FileExistsError: File already exists: /nix/store/6jp08s8bc4jz40bppa2wkywqgccq7rsr-quodlibet-4.7.1/bin/quodlibet
```
