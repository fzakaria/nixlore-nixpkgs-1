From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onthespot: 0.5 -> 1.0.4
Date: Wed, 20 Nov 2024 06:39:40 +0000
Message-ID: <356878.c2487623269@nixpkgs.nixlore.dev>
In-Reply-To: <356878@nixpkgs.nixlore.dev>
References: <356878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356878#issuecomment-2487623269
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to run the client I get
```
[nix-shell:~/.cache/nixpkgs-review/pr-356878]$ ./results/onthespot/bin/onthespot-cli 
Traceback (most recent call last):
  File "/nix/store/4z48icnrwszkr2yrb3k6cgmakb3iivbd-onthespot-1.0.2/bin/..onthespot-cli-wrapped-wrapped", line 6, in <module>
    from onthespot.cli import main
  File "/nix/store/4z48icnrwszkr2yrb3k6cgmakb3iivbd-onthespot-1.0.2/lib/python3.12/site-packages/onthespot/__init__.py", line 7, in <module>
    from .gui.mainui import MainWindow
  File "/nix/store/4z48icnrwszkr2yrb3k6cgmakb3iivbd-onthespot-1.0.2/lib/python3.12/site-packages/onthespot/gui/mainui.py", line 9, in <module>
    from ..utils import is_latest_release, open_item
  File "/nix/store/4z48icnrwszkr2yrb3k6cgmakb3iivbd-onthespot-1.0.2/lib/python3.12/site-packages/onthespot/utils.py", line 8, in <module>
    from librespot.core import Session
  File "/nix/store/6xpywqzd46wcw111pk7642ixnfbx0jnk-python3.12-librespot-0.0.9/lib/python3.12/site-packages/librespot/__init__.py", line 3, in <module>
    from librespot.proto.Keyexchange_pb2 import BuildInfo, Platform, Product, ProductFlags
  File "/nix/store/6xpywqzd46wcw111pk7642ixnfbx0jnk-python3.12-librespot-0.0.9/lib/python3.12/site-packages/librespot/proto/Keyexchange_pb2.py", line 31, in <module>
    _descriptor.EnumValueDescriptor(
  File "/nix/store/qs1dq3148cidflfqkl7nlg8qij0m77ja-python3.12-protobuf-5.28.3/lib/python3.12/site-packages/google/protobuf/descriptor.py", line 920, in __new__
    _message.Message._CheckCalledFromGeneratedFile()
TypeError: Descriptors cannot be created directly.
If this call came from a _pb2.py file, your generated code is out of date and must be regenerated with protoc >= 3.19.0.
If you cannot immediately regenerate your protos, some other possible workarounds are:
 1. Downgrade the protobuf package to 3.20.x or lower.
 2. Set PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION=python (but this will use pure-Python parsing and will be much slower).

More information: https://developers.google.com/protocol-buffers/docs/news/2022-05-06#python-updates
```
