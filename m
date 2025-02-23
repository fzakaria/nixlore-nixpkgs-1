From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2025-01-25 -> nightly-2025-03-28
Date: Sun, 23 Feb 2025 16:42:27 +0000
Message-ID: <384323.c2676979298@nixpkgs.nixlore.dev>
In-Reply-To: <384323@nixpkgs.nixlore.dev>
References: <384323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384323#issuecomment-2676979298
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm... I don't fully understand what's failing on Darwin, but here's the logs:
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/pj0jyd33znsnw5f5ix3f4rrspr4hr3y6-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Traceback (most recent call last):
  File "/nix/store/00zf2fjiw5b4sxj5rr5diglfics20sih-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 15, in <module>
    import requests
  File "/nix/store/y612b87ccap980yg8xq66cdiwbwj2i82-python3-3.12.9-env/lib/python3.12/site-packages/requests/__init__.py", line 164, in <mod>
    from .api import delete, get, head, options, patch, post, put, request
  File "/nix/store/y612b87ccap980yg8xq66cdiwbwj2i82-python3-3.12.9-env/lib/python3.12/site-packages/requests/api.py", line 11, in <module>
    from . import sessions
  File "/nix/store/y612b87ccap980yg8xq66cdiwbwj2i82-python3-3.12.9-env/lib/python3.12/site-packages/requests/sessions.py", line 15, in <modu>
    from .adapters import HTTPAdapter
  File "/nix/store/y612b87ccap980yg8xq66cdiwbwj2i82-python3-3.12.9-env/lib/python3.12/site-packages/requests/adapters.py", line 81, in <modu>
    _preloaded_ssl_context.load_verify_locations(
PermissionError: [Errno 1] Operation not permitted
```
