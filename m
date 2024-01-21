From: "cwp" <cwp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix venv creation in Python environments
Date: Sun, 21 Jan 2024 01:07:29 +0000
Message-ID: <275701.c1902467708@nixpkgs.nixlore.dev>
In-Reply-To: <275701@nixpkgs.nixlore.dev>
References: <275701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275701#issuecomment-1902467708
X-GitHub-Login: cwp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the basic problem is that "bare" python packages (ie, not part of an environment) need to simulate an environment to be able to work properly. They have two layers of wrappers:

- the outer wrapper manipulates the PATH env var so that it contains the bin directories of any package that the python package depends on. So if the python program uses multiprocessing or something it can find the binaries it needs.
- the inner wrapper adds the site-packages directory of any python dependencies to the sys.path before executing the package-supplied python code.

Both of those are unnecessary in the context of an environment, because all those dependencies are already symlinked in to the environment's bin and site-package directories.

It *seems* like the way it should work is to strip off all those wrappers and put in a new shebang to the environment's python executable. So instead of a binary wrapper pointing to this:

```
#!/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/bin/python3.10
# -*- coding: utf-8 -*-
import sys;import site;import functools;sys.argv[0] = '/nix/store/r7n6hzy5janbv7bvrw2xax3sd9iwz40g-python3.10-pytest-7.2.1/bin/pytest';functools.reduce(lambda k, p: site.addsitedir(p, k), ['/nix/store/r7n6hzy5janbv7bvrw2xax3sd9iwz40g-python3.10-pytest-7.2.1/lib/python3.10/site-packages','/nix/store/n97ms26k900mlgip7ad9mc40g4g0nwy3-python3.10-attrs-22.2.0/lib/python3.10/site-packages','/nix/store/3lks52c2b3igaigx09rddr5wzkhw7vzd-python3.10-iniconfig-2.0.0/lib/python3.10/site-packages','/nix/store/vkvxsv4xssj43nsj5a14zyvxgsxjh6qw-python3.10-packaging-23.0/lib/python3.10/site-packages','/nix/store/b6wik9lxkwxc3z7ffi6sh5q5c30xkkw4-python3.10-pluggy-1.0.0/lib/python3.10/site-packages','/nix/store/g1lhz85rb55qhadqy4mqpynbrq25lys9-python3.10-py-1.11.0/lib/python3.10/site-packages','/nix/store/zrinpz8gw00z3f77l7pxb3lxd4dip1ps-python3.10-tomli-2.0.1/lib/python3.10/site-packages','/nix/store/n4s9pnpw72b7xy01wgdzj73rnzp4y6an-python3.10-exceptiongroup-1.1.0/lib/python3.10/site-packages'], site._init_pathinfo());
import re
import sys
from pytest import console_main
if __name__ == '__main__':
    sys.argv[0] = re.sub(r'(-script\.pyw|\.exe)?$', '', sys.argv[0])
    sys.exit(console_main())
```

We have this a separate copy in the environment bin dir that looks like this:

```
#!/nix/store/6f199d37c4xpd3jg5lh0xshhn2wry7rq-python3-3.10.12-env/bin/python3.10
# -*- coding: utf-8 -*-
import re
import sys
from pytest import console_main
if __name__ == '__main__':
    sys.argv[0] = re.sub(r'(-script\.pyw|\.exe)?$', '', sys.argv[0])
    sys.exit(console_main())
```
