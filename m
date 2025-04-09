From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vl-convert-python: init at 1.7.0
Date: Wed, 09 Apr 2025 00:52:36 +0000
Message-ID: <397233.c2787968172@nixpkgs.nixlore.dev>
In-Reply-To: <397233@nixpkgs.nixlore.dev>
References: <397233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397233#issuecomment-2787968172
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin failues look maybe networking related:
```
error: builder for '/nix/store/qvz4mxakypglg8q9jbkdi0v87v8pdryv-vl-convert-python-1.7.0-vendor-staging.drv' failed with exit code 1;
       last 18 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/ij7pdifd44f5y5rsprzjx9wvnmpsp9gb-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: buildPhase
       > Traceback (most recent call last):
       >   File "/nix/store/1sac2dm9dbd6iwxw3pdbzh739s5pw884-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 15, in <module>
       >     import requests
       >   File "/nix/store/2kcy81nj3hb3c7ma0hg0ry8lbbd4cywa-python3-3.12.9-env/lib/python3.12/site-packages/requests/__init__.py", line 164, in <module>
       >     from .api import delete, get, head, options, patch, post, put, request
       >   File "/nix/store/2kcy81nj3hb3c7ma0hg0ry8lbbd4cywa-python3-3.12.9-env/lib/python3.12/site-packages/requests/api.py", line 11, in <module>
       >     from . import sessions
       >   File "/nix/store/2kcy81nj3hb3c7ma0hg0ry8lbbd4cywa-python3-3.12.9-env/lib/python3.12/site-packages/requests/sessions.py", line 15, in <module>
       >     from .adapters import HTTPAdapter
       >   File "/nix/store/2kcy81nj3hb3c7ma0hg0ry8lbbd4cywa-python3-3.12.9-env/lib/python3.12/site-packages/requests/adapters.py", line 81, in <module>
       >     _preloaded_ssl_context.load_verify_locations(
       > PermissionError: [Errno 1] Operation not permitted
       For full logs, run 'nix log /nix/store/qvz4mxakypglg8q9jbkdi0v87v8pdryv-vl-convert-python-1.7.0-vendor-staging.drv'.
error: 1 dependencies of derivation '/nix/store/wlksljah26gkr1zpmwl1ig3f2k70v2kw-vl-convert-python-1.7.0-vendor.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9vgp2mgidzsazz0k5lcsjvlad9x821s4-python3.12-vl-convert-python-1.7.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bbnv87lw6ff0z84vrqafcmgclha6ya3s-python3.13-vl-convert-python-1.7.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/4g9krxcxm6pfpkwpp7mr4fmvhs7smfwj-review-shell.drv' failed to build
```
I wonder if `__darwinAllowLocalNetworking = true` would help. Sorry can't test right now.
