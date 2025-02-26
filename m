From: "beeb" <beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lintspec: fetch-cargo-vendor-util fails during build
Date: Wed, 26 Feb 2025 21:50:45 +0000
Message-ID: <385366.c2686282437@nixpkgs.nixlore.dev>
In-Reply-To: <385366@nixpkgs.nixlore.dev>
References: <385366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385366#issuecomment-2686282437
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok did the change, ran the command, and it fails before the cat:
```
checking outputs of '/nix/store/flpq9vcms10p074w7k6zv5fyx1vjjhrv-cargo-auditable-0.6.5-vendor-staging.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/vsss2l1h7sq6ppdvlr7zzp9kxz9nwqcr-source
source root is source
Running phase: patchPhase
Running phase: buildPhase
Traceback (most recent call last):
  File "<frozen runpy>", line 189, in _run_module_as_main
  File "<frozen runpy>", line 112, in _get_module_details
  File "/nix/store/fryx95sbwrjrbah4a7xg5lqkl3l12dyf-python3-3.12.9-env/lib/python3.12/site-packages/requests/__init__.py", line 164, in <module>
    from .api import delete, get, head, options, patch, post, put, request
  File "/nix/store/fryx95sbwrjrbah4a7xg5lqkl3l12dyf-python3-3.12.9-env/lib/python3.12/site-packages/requests/api.py", line 11, in <module>
    from . import sessions
  File "/nix/store/fryx95sbwrjrbah4a7xg5lqkl3l12dyf-python3-3.12.9-env/lib/python3.12/site-packages/requests/sessions.py", line 15, in <module>
    from .adapters import HTTPAdapter
  File "/nix/store/fryx95sbwrjrbah4a7xg5lqkl3l12dyf-python3-3.12.9-env/lib/python3.12/site-packages/requests/adapters.py", line 81, in <module>
    _preloaded_ssl_context.load_verify_locations(
PermissionError: [Errno 1] Operation not permitted
```
The error seems to happen on the line `cert=$(python3 -m requests.certs)`.
