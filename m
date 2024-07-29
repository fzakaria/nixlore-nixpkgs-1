From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3-venv broken
Date: Mon, 29 Jul 2024 14:25:09 +0000
Message-ID: <330583.c2256090333@nixpkgs.nixlore.dev>
In-Reply-To: <330583@nixpkgs.nixlore.dev>
References: <330583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330583#issuecomment-2256090333
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's how `./venv_dir/bin/pip` looks like:
```python3
#!/home/nix/tmp/venv_dir/bin/python3.12
# -*- coding: utf-8 -*-
import re
import sys
from pip._internal.cli.main import main
if __name__ == '__main__':
    sys.argv[0] = re.sub(r'(-script\.pyw|\.exe)?$', '', sys.argv[0])
    sys.exit(main())
```

It looks like `from pip` import resolves to `/nix/store/bk06jpp1hswx6i8zyzbk4lgkfyq92qic-python3.10-pip-22.3.1/lib/python3.10/site-packages/pip`, which is completely incorrect python version.

When I run the "Steps to Reproduce" I was already in a `nix-shell` shell with python3.10. `nix-shell` sets $PYTHONPATH. `nix shell` didn't set $PYTHONPATH. That's why import was resolved incorrectly.
