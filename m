From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.wandb
Date: Sun, 20 Oct 2024 18:58:55 +0000
Message-ID: <349691.c2425178545@nixpkgs.nixlore.dev>
In-Reply-To: <349691@nixpkgs.nixlore.dev>
References: <349691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349691#issuecomment-2425178545
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what's the relationship between aider-chat and wandb exactly?

`python311Packages.wandb` fails to build with
```
Check whether the following modules can be imported: wandb
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/0bygl9k94j0xkxq7cmxnpqdqf8va5k7j-python3-3.11.10/lib/python3.11/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1147, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 690, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 940, in exec_module
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "/nix/store/g5s7lmgs4dznnmqzycs3gs0b5szfpxsn-python3.11-wandb-0.16.0/lib/python3.11/site-packages/wandb/__init__.py", line 27, in <module>
    from wandb import sdk as wandb_sdk
  File "/nix/store/g5s7lmgs4dznnmqzycs3gs0b5szfpxsn-python3.11-wandb-0.16.0/lib/python3.11/site-packages/wandb/sdk/__init__.py", line 4, in <module>
    from .artifacts.artifact import Artifact  # noqa: F401
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/g5s7lmgs4dznnmqzycs3gs0b5szfpxsn-python3.11-wandb-0.16.0/lib/python3.11/site-packages/wandb/sdk/artifacts/artifact.py", line 36, in <module>
    from wandb.apis.normalize import normalize_exceptions
  File "/nix/store/g5s7lmgs4dznnmqzycs3gs0b5szfpxsn-python3.11-wandb-0.16.0/lib/python3.11/site-packages/wandb/apis/__init__.py", line 43, in <module>
    from .internal import Api as InternalApi  # noqa
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/g5s7lmgs4dznnmqzycs3gs0b5szfpxsn-python3.11-wandb-0.16.0/lib/python3.11/site-packages/wandb/apis/internal.py", line 3, in <module>
    from wandb.sdk.internal.internal_api import Api as InternalApi
  File "/nix/store/g5s7lmgs4dznnmqzycs3gs0b5szfpxsn-python3.11-wandb-0.16.0/lib/python3.11/site-packages/wandb/sdk/internal/internal_api.py", line 48, in <module>
    from ..lib import retry
  File "/nix/store/g5s7lmgs4dznnmqzycs3gs0b5szfpxsn-python3.11-wandb-0.16.0/lib/python3.11/site-packages/wandb/sdk/lib/retry.py", line 17, in <module>
    from .mailbox import ContextCancelledError
  File "/nix/store/g5s7lmgs4dznnmqzycs3gs0b5szfpxsn-python3.11-wandb-0.16.0/lib/python3.11/site-packages/wandb/sdk/lib/mailbox.py", line 102, in <module>
    class _MailboxSlot:
  File "/nix/store/g5s7lmgs4dznnmqzycs3gs0b5szfpxsn-python3.11-wandb-0.16.0/lib/python3.11/site-packages/wandb/sdk/lib/mailbox.py", line 103, in _MailboxSlot
    _result: Optional[pb.Result]
                      ^^^^^^^^^
AttributeError: module 'wandb.proto.wandb_internal_pb2' has no attribute 'Result'
```
That in turn causes `aider-chat` to fail down the line.
