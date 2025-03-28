From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Fri, 28 Mar 2025 15:19:48 +0000
Message-ID: <388735.c2761674517@nixpkgs.nixlore.dev>
In-Reply-To: <388735@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#issuecomment-2761674517
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 3.13 cut-cross-entropy is giving this error:
```
     >   File "/nix/store/jl0v8jhiq8ljcwrj96wmp2lz4f90vs44-python3.13-cut-cross-entropy-0-unstable-2024-03-10/lib/python3.13/site-packages/cut_cross_entropy/__in…
┃        >     from cut_cross_entropy.linear_cross_entropy import (
┃        >     ...<2 lines>...
┃        >     )
┃        >   File "/nix/store/jl0v8jhiq8ljcwrj96wmp2lz4f90vs44-python3.13-cut-cross-entropy-0-unstable-2024-03-10/lib/python3.13/site-packages/cut_cross_entropy/line…
┃        >     from cut_cross_entropy.torch_compile import torch_compile_linear_cross_entropy
┃        >   File "/nix/store/jl0v8jhiq8ljcwrj96wmp2lz4f90vs44-python3.13-cut-cross-entropy-0-unstable-2024-03-10/lib/python3.13/site-packages/cut_cross_entropy/torc…
┃        >     from cut_cross_entropy.utils import (
┃        >     ...<3 lines>...
┃        >     )
┃        >   File "/nix/store/jl0v8jhiq8ljcwrj96wmp2lz4f90vs44-python3.13-cut-cross-entropy-0-unstable-2024-03-10/lib/python3.13/site-packages/cut_cross_entropy/util…
┃        >     @torch.compile(fullgraph=True, dynamic=True)
┃        >      ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
┃        >   File "/nix/store/a13nm7b7anwvz99458pqww832mk2d1xi-python3.13-torch-2.5.1/lib/python3.13/site-packages/torch/__init__.py", line 2416, in compile
┃        >     raise RuntimeError("Dynamo is not supported on Python 3.13+")
┃        > RuntimeError: Dynamo is not supported on Python 3.13+
┃        For full logs, run 'nix log /nix/store/68a3a76jaray6bnxh0z7qkgf0lx0a4c8-python3.13-cut-cross-entropy-0-unstable-2024-03-10.drv'.
```
