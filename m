From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchCargoVendor: build failure on darwin due to unreadable certificate bundle
Date: Mon, 31 Mar 2025 18:03:25 +0000
Message-ID: <394972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394972
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought I should open this issue so that I will be able to share the link to it in the future.

Related:
- https://github.com/NixOS/nixpkgs/pull/303307
- https://github.com/NixOS/nixpkgs/issues/345226
- https://github.com/NixOS/nixpkgs/pull/345322
- https://github.com/NixOS/nixpkgs/pull/401942

Related specifically to `fetchCargoVendor`:
- https://github.com/NixOS/nixpkgs/pull/382251
- https://github.com/NixOS/nixpkgs/issues/385366
- https://github.com/NixOS/nixpkgs/issues/394068
- https://github.com/NixOS/nixpkgs/issues/394968

Nix-side stuff
- https://github.com/NixOS/nix/issues/12698
- https://gerrit.lix.systems/c/lix/+/2869
- https://gerrit.lix.systems/c/lix/+/2906

When using Darwin and having the sandbox enabled you're going to get the following error with `fetchCargoVendor`:
```
Traceback (most recent call last):
 File "/nix/store/1sac2dm9dbd6iwxw3pdbzh739s5pw884-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 15, in <module>
   import requests
 File "/nix/store/2kcy81nj3hb3c7ma0hg0ry8lbbd4cywa-python3-3.12.9-env/lib/python3.12/site-packages/requests/__init__.py", line 164, in <module>
   from .api import delete, get, head, options, patch, post, put, request
 File "/nix/store/2kcy81nj3hb3c7ma0hg0ry8lbbd4cywa-python3-3.12.9-env/lib/python3.12/site-packages/requests/api.py", line 11, in <module>
   from . import sessions
 File "/nix/store/2kcy81nj3hb3c7ma0hg0ry8lbbd4cywa-python3-3.12.9-env/lib/python3.12/site-packages/requests/sessions.py", line 15, in <module>
   from .adapters import HTTPAdapter
 File "/nix/store/2kcy81nj3hb3c7ma0hg0ry8lbbd4cywa-python3-3.12.9-env/lib/python3.12/site-packages/requests/adapters.py", line 81, in <module>
   _preloaded_ssl_context.load_verify_locations(
PermissionError: [Errno 1] Operation not permitted
```
This is because `$NIX_SSL_CERT_FILE` is inherited from the nix-daemon, but the path is not in the sandbox whitelist of nix.
So you get an error because the sandbox rules don't allow you to read that file.

As a workaround you can relax the sandbox temporarily.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/394972
