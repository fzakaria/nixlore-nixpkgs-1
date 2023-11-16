From: "fitzgibbon" <fitzgibbon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: awscli2-2.13.33 failing due to urllib3 2.0
Date: Thu, 16 Nov 2023 10:27:53 +0000
Message-ID: <267864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267864
X-GitHub-Login: fitzgibbon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In nixpkgs-unstable, `awscli` is broken because it has pulled in `urllib3` 2.0 which it doesn't yet support. In the source for `awscli2`, the derivation attempts to override `urllib3` to an older version (1.26.18) but this doesn't seem to work. I'm not sure why.

The end result is that when running `awscli2` I receive the following error and no commands are processed:
```
❯ aws
Traceback (most recent call last):
  File "/nix/store/p24hwf6pycs9h8rsm2fq5iflc8abhw29-awscli2-2.13.33/bin/.aws-wrapped", line 20, in <module>
    import awscli.clidriver
  File "/nix/store/p24hwf6pycs9h8rsm2fq5iflc8abhw29-awscli2-2.13.33/lib/python3.11/site-packages/awscli/clidriver.py", line 21, in <module>
    import botocore.session
  File "/nix/store/p24hwf6pycs9h8rsm2fq5iflc8abhw29-awscli2-2.13.33/lib/python3.11/site-packages/awscli/botocore/session.py", line 27, in <module>
    import botocore.client
  File "/nix/store/p24hwf6pycs9h8rsm2fq5iflc8abhw29-awscli2-2.13.33/lib/python3.11/site-packages/awscli/botocore/client.py", line 16, in <module>
    from botocore import UNSIGNED, waiter, xform_name
  File "/nix/store/p24hwf6pycs9h8rsm2fq5iflc8abhw29-awscli2-2.13.33/lib/python3.11/site-packages/awscli/botocore/waiter.py", line 17, in <module>
    from botocore.docs.docstring import WaiterDocstring
  File "/nix/store/p24hwf6pycs9h8rsm2fq5iflc8abhw29-awscli2-2.13.33/lib/python3.11/site-packages/awscli/botocore/docs/__init__.py", line 15, in <module>
    from botocore.docs.service import ServiceDocumenter
  File "/nix/store/p24hwf6pycs9h8rsm2fq5iflc8abhw29-awscli2-2.13.33/lib/python3.11/site-packages/awscli/botocore/docs/service.py", line 14, in <module>
    from botocore.docs.client import ClientDocumenter, ClientExceptionsDocumenter
  File "/nix/store/p24hwf6pycs9h8rsm2fq5iflc8abhw29-awscli2-2.13.33/lib/python3.11/site-packages/awscli/botocore/docs/client.py", line 16, in <module>
    from botocore.docs.example import ResponseExampleDocumenter
  File "/nix/store/p24hwf6pycs9h8rsm2fq5iflc8abhw29-awscli2-2.13.33/lib/python3.11/site-packages/awscli/botocore/docs/example.py", line 13, in <module>
    from botocore.docs.shape import ShapeDocumenter
  File "/nix/store/p24hwf6pycs9h8rsm2fq5iflc8abhw29-awscli2-2.13.33/lib/python3.11/site-packages/awscli/botocore/docs/shape.py", line 19, in <module>
    from botocore.utils import is_json_value_header
  File "/nix/store/p24hwf6pycs9h8rsm2fq5iflc8abhw29-awscli2-2.13.33/lib/python3.11/site-packages/awscli/botocore/utils.py", line 33, in <module>
    import botocore.httpsession
  File "/nix/store/p24hwf6pycs9h8rsm2fq5iflc8abhw29-awscli2-2.13.33/lib/python3.11/site-packages/awscli/botocore/httpsession.py", line 21, in <module>
    from urllib3.util.ssl_ import (
ImportError: cannot import name 'DEFAULT_CIPHERS' from 'urllib3.util.ssl_' (/nix/store/2h9jfrb402bfga02h9v1m2wfrjrrsj17-python3.11-urllib3-2.0.5/lib/python3.11/site-packages/urllib3/util/ssl_.py)
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `awscli2` from `nixpkgs-unstable`.
2. Run `awscli2` with any command-line parameters.
3. Observe error text.

### Expected behavior
`awscli2` should function as intended.

### Notify maintainers
@bhipple @davegallant @bryanasdev000 @devusb @anthonyroussel

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these 6 paths will be fetched (0.96 MiB download, 10.18 MiB unpacked):
  /nix/store/h5pshzq92r2xcv6w1p10cmkar4nyv0xp-file-5.45
  /nix/store/azkk9647ivcaa29fpb8viwj879q7yjw4-gnu-config-2023-07-31
  /nix/store/9dh2csn531by6b1vr9jv85v4k17xwkid-gnumake-4.4.1
  /nix/store/znqwpxy9jlxcgi2ms2hga0ch87bbbr9g-patchelf-0.15.0
  /nix/store/bbxdw4rgwwl3gnajri82yidr1nlsfskf-stdenv-linux
  /nix/store/6g3mnziija245czxdqvs4k4sc6lad0sw-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/azkk9647ivcaa29fpb8viwj879q7yjw4-gnu-config-2023-07-31' from 'https://cache.iog.io'...
copying path '/nix/store/h5pshzq92r2xcv6w1p10cmkar4nyv0xp-file-5.45' from 'https://cache.iog.io'...
copying path '/nix/store/9dh2csn531by6b1vr9jv85v4k17xwkid-gnumake-4.4.1' from 'https://cache.iog.io'...
copying path '/nix/store/znqwpxy9jlxcgi2ms2hga0ch87bbbr9g-patchelf-0.15.0' from 'https://cache.iog.io'...
copying path '/nix/store/6g3mnziija245czxdqvs4k4sc6lad0sw-update-autotools-gnu-config-scripts-hook' from 'https://cache.iog.io'...
copying path '/nix/store/bbxdw4rgwwl3gnajri82yidr1nlsfskf-stdenv-linux' from 'https://cache.iog.io'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.1, NixOS, 23.11 (Tapir), 23.11.20231115.592047f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(niall): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/267864
