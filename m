From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.langchain-core: 0.3.31 -> 0.3.35
Date: Mon, 17 Feb 2025 04:10:40 +0000
Message-ID: <382206.c2661931002@nixpkgs.nixlore.dev>
In-Reply-To: <382206@nixpkgs.nixlore.dev>
References: <382206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382206#issuecomment-2661931002
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So the issue here is that `dbx` overrides `pydantic` to `pydantic_1` which breaks python-on-whales but likely other packages as well. It might make more sense to try to jailbreak that first instead of patching python-on-whales to accept an old pydantic?

I wasn't able to remove the jailbreak but I noticed something interesting: `dbx` indirectly uses `aiohttp` which uses `python-on-whales` (for a test). `dbx` also imports `python-on-whales` directly.

Here's the relevant error message from `nixpkgs-review` on this pr:
```sh
error: builder for '/nix/store/afzmp1ylxnh00qa8s3bsrhjiykv6ibrm-python3.12-python-on-whales-0.75.1.drv' failed with exit code 1;
       last 25 log lines:
       > adding 'python_on_whales/components/swarm/cli_wrapper.py'
       > adding 'python_on_whales/components/system/__init__.py'
       > adding 'python_on_whales/components/system/cli_wrapper.py'
       > adding 'python_on_whales/components/system/models.py'
       > adding 'python_on_whales/components/task/__init__.py'
       > adding 'python_on_whales/components/task/cli_wrapper.py'
       > adding 'python_on_whales/components/task/models.py'
       > adding 'python_on_whales/components/trust/__init__.py'
       > adding 'python_on_whales/components/trust/cli_wrapper.py'
       > adding 'python_on_whales/components/volume/__init__.py'
       > adding 'python_on_whales/components/volume/cli_wrapper.py'
       > adding 'python_on_whales/components/volume/models.py'
       > adding 'python_on_whales-0.75.1.dist-info/METADATA'
       > adding 'python_on_whales-0.75.1.dist-info/WHEEL'
       > adding 'python_on_whales-0.75.1.dist-info/entry_points.txt'
       > adding 'python_on_whales-0.75.1.dist-info/top_level.txt'
       > adding 'python_on_whales-0.75.1.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built python_on_whales-0.75.1-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for python_on_whales-0.75.1-py3-none-any.whl
       >   - pydantic!=2.0.*,<3,>=2 not satisfied by version 1.10.21
       For full logs, run 'nix log /nix/store/afzmp1ylxnh00qa8s3bsrhjiykv6ibrm-python3.12-python-on-whales-0.75.1.drv'.
error: 1 dependencies of derivation '/nix/store/vdaps4zqvpsymnx6kkhz6y69g0jn2igy-python3.12-aiohttp-3.11.11.drv' failed to build
```
If you remove `aiohttp`'s dependency on `python-on-whales` (and disable its autobahn.py test path), `nixpkgs-review` starts working again.

Am I heading in the wrong direction?
