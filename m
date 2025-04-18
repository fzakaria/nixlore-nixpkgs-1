From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: 2.2-unstable-2024-05-14 -> 2.2.3
Date: Fri, 18 Apr 2025 13:34:47 +0000
Message-ID: <399386.c2815463304@nixpkgs.nixlore.dev>
In-Reply-To: <399386@nixpkgs.nixlore.dev>
References: <399386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399386#issuecomment-2815463304
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On darwin we hit https://github.com/NixOS/nixpkgs/issues/385366 (https://github.com/NixOS/nix/issues/12698)
```
$ nix build ./nixpkgs#espanso
error: builder for '/nix/store/hd0lzmmxgb5wy4hii1b14d7wv16fabzp-espanso-2.2.3-vendor-staging.drv' failed with exit code 1;
       last 18 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/7nhnw4nazi28aygvsf5sr7fmzjk1vn5p-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: buildPhase
       > Traceback (most recent call last):
       >   File "/nix/store/2iznp3cd8swp6aaj4ysz5gbx2qdkgpl5-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 16, in <module>
       >     import requests
       >   File "/nix/store/0d8pfl9jylnsv04ynf09kc086ps22n7c-python3-3.12.9-env/lib/python3.12/site-packages/requests/__init__.py", line 164, in <module>
       >     from .api import delete, get, head, options, patch, post, put, request
       >   File "/nix/store/0d8pfl9jylnsv04ynf09kc086ps22n7c-python3-3.12.9-env/lib/python3.12/site-packages/requests/api.py", line 11, in <module>
       >     from . import sessions
       >   File "/nix/store/0d8pfl9jylnsv04ynf09kc086ps22n7c-python3-3.12.9-env/lib/python3.12/site-packages/requests/sessions.py", line 15, in <module>
       >     from .adapters import HTTPAdapter
       >   File "/nix/store/0d8pfl9jylnsv04ynf09kc086ps22n7c-python3-3.12.9-env/lib/python3.12/site-packages/requests/adapters.py", line 81, in <module>
       >     _preloaded_ssl_context.load_verify_locations(
       > PermissionError: [Errno 1] Operation not permitted
       For full logs, run 'nix log /nix/store/hd0lzmmxgb5wy4hii1b14d7wv16fabzp-espanso-2.2.3-vendor-staging.drv'.
error: 1 dependencies of derivation '/nix/store/hqkmf1pq0xyibklpxarhz4jzs8rsv5n1-espanso-2.2.3-vendor.drv' failed to build
error: 1 dependencies of derivation '/nix/store/58f2l3q2cyy18y8k8sj9fs05sda3ab5n-espanso-2.2.3.drv' failed to build
```
building without the sandbox we hit a failed replacement:
```
$ nix build --option sandbox relaxed ./nixpkgs#espanso
error: builder for '/nix/store/58f2l3q2cyy18y8k8sj9fs05sda3ab5n-espanso-2.2.3.drv' failed with exit code 1;
       last 8 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/7nhnw4nazi28aygvsf5sr7fmzjk1vn5p-source
       > source root is source
       > Executing cargoSetupPostUnpackHook
       > Finished cargoSetupPostUnpackHook
       > Running phase: patchPhase
       > patching script interpreter paths in scripts/create_bundle.sh
       > substituteStream() in derivation espanso-2.2.3: ERROR: pattern \"--with-libpng=builtin\" doesn't match anything in file 'espanso-modulo/build.rs'
```
