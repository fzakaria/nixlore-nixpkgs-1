From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.pythonImportsCheckHook: doesn't work with .pth files
Date: Fri, 19 Apr 2024 10:11:16 +0000
Message-ID: <289340.c2066259345@nixpkgs.nixlore.dev>
In-Reply-To: <289340@nixpkgs.nixlore.dev>
References: <289340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289340#issuecomment-2066259345
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Makes me wonder if this might fix the problem where jupyter kernels installed from venvs forget about the wrapper

I am not aware of that specific issue, is there a github issue for that already?

> What happens if we include in the same environment two python packages each shipping a sitecustomize.py?

[sitecustomize.py](https://docs.python.org/3/library/site.html#module-sitecustomize) is a normal python module, so the first one found on PYTHONPATH should "win" while all others are ignored.

So in the general case it's probably preferable to create sitecustomize.py in a separate derivation to include in the env, or just override postBuild in a withPackages-expression.
