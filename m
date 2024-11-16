From: "octvs" <octvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.papis: 0.13 -> 0.14
Date: Sat, 16 Nov 2024 16:35:52 +0000
Message-ID: <354823.c2480645815@nixpkgs.nixlore.dev>
In-Reply-To: <354823@nixpkgs.nixlore.dev>
References: <354823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354823#issuecomment-2480645815
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > As far as I understand from arxiv repo, they use `setup.py`, there is no `pyproject.toml` present, should it be still set to true?
>
> Yes, it should work nonetheless. (Although quite counter intuitive).

Now it fails to build with
```sh
$ nix build .#python3Packages.arxiv                       
warning: Git tree '/home/oct/git/nixpkgs' is dirty
error: builder for '/nix/store/wam7hlzgi1mcbfmzycbdns3sjzah4l3j-python3.12-arxiv-2.1.0.drv' failed with exit code 1;
       last 25 log lines:
       > writing requirements to arxiv.egg-info/requires.txt
       > writing top-level names to arxiv.egg-info/top_level.txt
       > reading manifest file 'arxiv.egg-info/SOURCES.txt'
       > adding license file 'LICENSE.txt'
       > writing manifest file 'arxiv.egg-info/SOURCES.txt'
       > Copying arxiv.egg-info to build/bdist.linux-x86_64/wheel/./arxiv-2.1.0-py3.12.egg-info
       > running install_scripts
       > creating build/bdist.linux-x86_64/wheel/arxiv-2.1.0.dist-info/WHEEL
       > creating '/build/source/dist/.tmp-51_34jd5/arxiv-2.1.0-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
       > adding 'arxiv/__init__.py'
       > adding 'arxiv/arxiv.py'
       > adding 'arxiv-2.1.0.dist-info/LICENSE.txt'
       > adding 'arxiv-2.1.0.dist-info/METADATA'
       > adding 'arxiv-2.1.0.dist-info/WHEEL'
       > adding 'arxiv-2.1.0.dist-info/top_level.txt'
       > adding 'arxiv-2.1.0.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built arxiv-2.1.0-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for arxiv-2.1.0-py3-none-any.whl
       >   - feedparser==6.0.10 not satisfied by version 6.0.11
       >   - requests==2.31.0 not satisfied by version 2.32.3
       For full logs, run 'nix log /nix/store/wam7hlzgi1mcbfmzycbdns3sjzah4l3j-python3.12-arxiv-2.1.0.drv'.
```
Somehow the `~=` clauses on `requirements.txt` of arxiv [1] does get understood
as `==` which fails the build. It builds fine without `pyproject=true`.

Beyond the build failure, can one find the reasoning [here][2] maybe?

> > I couldn't find explanation of the behaviour of `pythonOlder` either through google or `grep`ing through `nixpkgs`. Therefore wasn't sure if it is `<=` or `<`.
>
> `pythonOlder` litterally means "if older", so `<`. "3.11" is not older than "3.11", itself.

Thanks, should it rather be removed still?

> > Just to learn it fully: is there a reason to avoid using `pname` variable there?
>
> Yes, it could lead to a broken build if the name of the package is changed. It does not occur often, but this is considered as best practice.

That makes sense, thanks for the explanation. Let me know if I should do the
same for the `meta.changelog`, which also refers back to `meta.homepage`.
_Although I can't imagine a similar scenario for this case._

[1]: https://github.com/lukasschwab/arxiv.py/blob/a1180d0ec6851be4e8aaa5e11a1e5212724f1e8e/requirements.txt
[2]: https://github.com/NixOS/nixpkgs/issues/253154
