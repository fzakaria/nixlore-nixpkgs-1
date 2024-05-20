From: "pmorch" <pmorch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: awscli2-2.13.33 failing due to urllib3 2.0
Date: Mon, 20 May 2024 17:31:20 +0000
Message-ID: <267864.c2120892247@nixpkgs.nixlore.dev>
In-Reply-To: <267864@nixpkgs.nixlore.dev>
References: <267864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267864#issuecomment-2120892247
X-GitHub-Login: pmorch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May I ask: How is this fixed?

If I enter a `nix-shell` with this `shell.nix`:
```
let
  unstable = import (fetchTarball https://github.com/NixOS/nixpkgs/tarball/nixos-unstable/) {};
in
unstable.mkShellNoCC {
  packages = with unstable; [
    borgmatic
    awscli2
  ];
}
```
As far as I can tell, even on unstable it only works if I use `PYTHONPATH= aws`, which I hope we agree is broken.

My newbie assumption (that I'm too newbie to test) is that if this got fixed on Nov 16, 2023, the fix would have made it to unstable by now.
```
$ nix-shell --run 'PYTHONPATH= aws --version'
aws-cli/2.15.43 Python/3.11.9 Linux/6.1.87 source/x86_64.nixos.23 prompt/off

$ nix-shell --run 'aws --version'            
Traceback (most recent call last):
  File "/nix/store/w76l4fpgnlakpzm6cp4780p26lyb7fy9-awscli2-2.15.43/bin/.aws-wrapped", line 20, in <module>
    import awscli.clidriver
  File "/nix/store/w76l4fpgnlakpzm6cp4780p26lyb7fy9-awscli2-2.15.43/lib/python3.11/site-packages/awscli/clidriver.py", line 21, in <module>
    import botocore.session
  File "/nix/store/w76l4fpgnlakpzm6cp4780p26lyb7fy9-awscli2-2.15.43/lib/python3.11/site-packages/awscli/botocore/session.py", line 27, in <module>
    import botocore.client
  File "/nix/store/w76l4fpgnlakpzm6cp4780p26lyb7fy9-awscli2-2.15.43/lib/python3.11/site-packages/awscli/botocore/client.py", line 16, in <module>
    from botocore import UNSIGNED, waiter, xform_name
  File "/nix/store/w76l4fpgnlakpzm6cp4780p26lyb7fy9-awscli2-2.15.43/lib/python3.11/site-packages/awscli/botocore/waiter.py", line 17, in <module>
    from botocore.docs.docstring import WaiterDocstring
  File "/nix/store/w76l4fpgnlakpzm6cp4780p26lyb7fy9-awscli2-2.15.43/lib/python3.11/site-packages/awscli/botocore/docs/__init__.py", line 15, in <module>
    from botocore.docs.service import ServiceDocumenter
  File "/nix/store/w76l4fpgnlakpzm6cp4780p26lyb7fy9-awscli2-2.15.43/lib/python3.11/site-packages/awscli/botocore/docs/service.py", line 14, in <module>
    from botocore.docs.client import ClientDocumenter, ClientExceptionsDocumenter
  File "/nix/store/w76l4fpgnlakpzm6cp4780p26lyb7fy9-awscli2-2.15.43/lib/python3.11/site-packages/awscli/botocore/docs/client.py", line 16, in <module>
    from botocore.docs.example import ResponseExampleDocumenter
  File "/nix/store/w76l4fpgnlakpzm6cp4780p26lyb7fy9-awscli2-2.15.43/lib/python3.11/site-packages/awscli/botocore/docs/example.py", line 13, in <module>
    from botocore.docs.shape import ShapeDocumenter
  File "/nix/store/w76l4fpgnlakpzm6cp4780p26lyb7fy9-awscli2-2.15.43/lib/python3.11/site-packages/awscli/botocore/docs/shape.py", line 19, in <module>
    from botocore.utils import is_json_value_header
  File "/nix/store/w76l4fpgnlakpzm6cp4780p26lyb7fy9-awscli2-2.15.43/lib/python3.11/site-packages/awscli/botocore/utils.py", line 35, in <module>
    import botocore.httpsession
  File "/nix/store/w76l4fpgnlakpzm6cp4780p26lyb7fy9-awscli2-2.15.43/lib/python3.11/site-packages/awscli/botocore/httpsession.py", line 21, in <module>
    from urllib3.util.ssl_ import (
ImportError: cannot import name 'DEFAULT_CIPHERS' from 'urllib3.util.ssl_' (/nix/store/sq2gpzqg6l4pv0saazr3kr1sqmyr06a3-python3.11-urllib3-2.2.1/lib/python3.11/site-packages/urllib3/util/ssl_.py)
```
