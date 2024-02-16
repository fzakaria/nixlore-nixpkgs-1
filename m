From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.tikzplotlib
Date: Fri, 16 Feb 2024 17:57:20 +0000
Message-ID: <289305.c1948990308@nixpkgs.nixlore.dev>
In-Reply-To: <289305@nixpkgs.nixlore.dev>
References: <289305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289305#issuecomment-1948990308
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you mean? Is LaTeX really needed to generate the file? I thought that LaTeX would be needed only when inputting the file.

Also, I tried to use `pip` + `virtualenv`, I also get a similar issue:
```
>>> import tikzplotlib
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/tmp/python/venv/lib/python3.10/site-packages/tikzplotlib/__init__.py", line 5, in <module>
    from ._save import Flavors, get_tikz_code, save
  File "/tmp/python/venv/lib/python3.10/site-packages/tikzplotlib/_save.py", line 11, in <module>
    from . import _axes
  File "/tmp/python/venv/lib/python3.10/site-packages/tikzplotlib/_axes.py", line 3, in <module>
    from matplotlib.backends.backend_pgf import (
ImportError: cannot import name 'common_texification' from 'matplotlib.backends.backend_pgf' (/tmp/python/venv/lib/python3.10/site-packages/matplotlib/backends/backend_pgf.py)
>>> 

```
