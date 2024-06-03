From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: protonvpn-cli: ImportError: Typelib file for namespace 'GObject', version '2.0' not found
Date: Mon, 03 Jun 2024 16:25:27 +0000
Message-ID: <316956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316956
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`protonvpn-cli` fails on execution with:
```
❯ protonvpn-cli 
Traceback (most recent call last):
  File "/nix/store/0x1rkqvaiddldc1si8wjwphz7wbny269-python3.11-pygobject-3.48.2/lib/python3.11/site-packages/gi/importer.py", line 139, in create_module
    introspection_module = get_introspection_module(namespace)
                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0x1rkqvaiddldc1si8wjwphz7wbny269-python3.11-pygobject-3.48.2/lib/python3.11/site-packages/gi/module.py", line 267, in get_introspection_module
    module = IntrospectionModule(namespace, version)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0x1rkqvaiddldc1si8wjwphz7wbny269-python3.11-pygobject-3.48.2/lib/python3.11/site-packages/gi/module.py", line 114, in __init__
    repository.require(namespace, version)
gi.RepositoryError: Typelib file for namespace 'GObject', version '2.0' not found

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/v1ivw0p02kmkhk7d7x4sz4ig4p337qkk-protonvpn-cli-3.13.0/bin/.protonvpn-cli-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/v1ivw0p02kmkhk7d7x4sz4ig4p337qkk-protonvpn-cli-3.13.0/lib/python3.11/site-packages/protonvpn_cli/main.py", line 20, in main
    from .cli import ProtonVPNCLI
  File "/nix/store/v1ivw0p02kmkhk7d7x4sz4ig4p337qkk-protonvpn-cli-3.13.0/lib/python3.11/site-packages/protonvpn_cli/cli.py", line 5, in <module>
    from protonvpn_nm_lib.constants import APP_VERSION as lib_version
  File "/nix/store/ykxbphvcgja3y3px6qlkwkj08k35nfc0-python3.11-protonvpn-nm-lib-3.16.0/lib/python3.11/site-packages/protonvpn_nm_lib/__init__.py", line 3, in <module>
    from gi.repository import GIRepository
  File "/nix/store/0x1rkqvaiddldc1si8wjwphz7wbny269-python3.11-pygobject-3.48.2/lib/python3.11/site-packages/gi/importer.py", line 141, in create_module
    raise ImportError(e)
ImportError: Typelib file for namespace 'GObject', version '2.0' not found
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix run nixpkgs#protonvpn-cli`

### Expected behavior
ProtonVPN CLI should run normally.

### Additional context

As suggested by @SebTM adding `gobject-introspection` to `nativeBuildInputs` should help. I'll test it and create a PR.

### Notify maintainers
@WolfangAukang

### Metadata
```console

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.11 (Vicuña), 24.11pre632549.ad57eef4ef06`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(user): `"home-manager"`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/316956
