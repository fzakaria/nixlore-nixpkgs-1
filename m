From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.wandb
Date: Sat, 19 Oct 2024 08:26:00 +0000
Message-ID: <349691.c2423691187@nixpkgs.nixlore.dev>
In-Reply-To: <349691@nixpkgs.nixlore.dev>
References: <349691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349691#issuecomment-2423691187
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use `Build failure` template while creating issues of this kind in the future.
And ping listed package maintainers there, otherwise chances of them noticing this issue are very low.

---

Build on Hydra:
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.aider-chat.x86_64-linux
https://hydra.nixos.org/build/275627126

Fails on building its' dependency - `python311Packages.wandb`:
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.python311Packages.wandb.x86_64-linux
https://hydra.nixos.org/build/275637406

Listed maintainer for `python311Packages.wandb`:
@samuela

Error log:
```text
  File "/nix/store/570k2mvf9qs83v5v7x02j9i66xcwhq27-python3.11-wandb-0.16.0/lib/python3.11/site-packages/wandb/apis/__init__.py", line 43, in <module>
    from .internal import Api as InternalApi  # noqa
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/570k2mvf9qs83v5v7x02j9i66xcwhq27-python3.11-wandb-0.16.0/lib/python3.11/site-packages/wandb/apis/internal.py", line 3, in <module>
    from wandb.sdk.internal.internal_api import Api as InternalApi
  File "/nix/store/570k2mvf9qs83v5v7x02j9i66xcwhq27-python3.11-wandb-0.16.0/lib/python3.11/site-packages/wandb/sdk/internal/internal_api.py", line 48, in <module>
    from ..lib import retry
  File "/nix/store/570k2mvf9qs83v5v7x02j9i66xcwhq27-python3.11-wandb-0.16.0/lib/python3.11/site-packages/wandb/sdk/lib/retry.py", line 17, in <module>
    from .mailbox import ContextCancelledError
  File "/nix/store/570k2mvf9qs83v5v7x02j9i66xcwhq27-python3.11-wandb-0.16.0/lib/python3.11/site-packages/wandb/sdk/lib/mailbox.py", line 102, in <module>
    class _MailboxSlot:
  File "/nix/store/570k2mvf9qs83v5v7x02j9i66xcwhq27-python3.11-wandb-0.16.0/lib/python3.11/site-packages/wandb/sdk/lib/mailbox.py", line 103, in _MailboxSlot
    _result: Optional[pb.Result]
                      ^^^^^^^^^
AttributeError: module 'wandb.proto.wandb_internal_pb2' has no attribute 'Result'
```
Based on error message and looking at upstream issues/PRs:
https://github.com/wandb/wandb/pull/7979
it is probably using incompatible `protobuf` version (thought version in nixpkgs does not include that upstream PR that would message it more explicitly).
Looking at `0.16.0` that is in nixpkgs:
https://github.com/wandb/wandb/blob/c6b7a82a152e8efee84cb7f0887532c482ccd6c1/pyproject.toml#L24
it does not seem to support `python311Packages.protobuf5` which became default in https://github.com/NixOS/nixpkgs/pull/338885
