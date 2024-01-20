From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Sat, 20 Jan 2024 02:06:35 +0000
Message-ID: <282184.c1901589663@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1901589663
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From the looks of your flake this shouldn't be the case, but I'm guessing that this is a reproduction distilled from a more complex flake/project?

Yes this is distilled from a real world flake.

> Sometimes multiple jaxlib versions can get pulled in as transitive dependencies

It seems that in my dev shell `PYTHONPATH` is not set. However, running

```python
import sys
print(sys.path)
```

produces:

```console
['', '/nix/store/p1zbyfrpj3hq50mxh5hmxl3kqpa2b1am-python3-3.11.6/lib/python311.zip', '/nix/store/p1zbyfrpj3hq50mxh5hmxl3kqpa2b1am-python3-3.11.6/lib/python3.11', '/nix/store/p1zbyfrpj3hq50mxh5hmxl3kqpa2b1am-python3-3.11.6/lib/python3.11/lib-dynload', '/nix/store/p1zbyfrpj3hq50mxh5hmxl3kqpa2b1am-python3-3.11.6/lib/python3.11/site-packages', '/nix/store/kwyj30nr4g40skc2m4nw0v2h1hh3miw5-python3-3.11.6-env/lib/python3.11/site-packages']
```

I looked into the `site-packages` of the `python3-3.11.6-3nv`:

```console
breakds@samaritan {~/projects/nixvital.org/ml-pkgs} $ lsd /nix/store/kwyj30nr4g40skc2m4nw0v2h1hh3miw5-python3-3.11.6-env/lib/python3.11/site-packages
󰌠 __pycache__                                 flatbuffers-23.5.26.dist-info   ml_dtypes                   opt_einsum-3.3.0.dist-info   six-1.16.0.dist-info
 _sysconfigdata__linux_x86_64-linux-gnu.py   jax                             ml_dtypes-0.3.1.dist-info   README.txt                   six.py
 absl                                        jax-0.4.20.dist-info            numpy                       scipy
 absl_py-1.4.0.dist-info                     jaxlib                          numpy-1.26.1.dist-info      scipy-1.11.3.dist-info
 flatbuffers                                 jaxlib-0.4.20.dist-info         opt_einsum                  sitecustomize.py
```

Apparently there is only one `jaxlib` being pulled in here.
