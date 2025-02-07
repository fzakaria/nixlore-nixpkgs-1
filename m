From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.httpx-sse: Disable broken test
Date: Fri, 07 Feb 2025 23:26:35 +0000
Message-ID: <380193.c2644317416@nixpkgs.nixlore.dev>
In-Reply-To: <380193@nixpkgs.nixlore.dev>
References: <380193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380193#issuecomment-2644317416
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would be better to include [florimondmanca/httpx-sse#29](https://github.com/florimondmanca/httpx-sse/pull/29) (commit [florimondmanca/httpx-sse@643938c](https://github.com/florimondmanca/httpx-sse/commit/643938c805e671fa20adcf314b447f862b77bcda)) as patch

Great idea. Unfortunately, it conflicts with the other patch and breaks the build (whether before or after the existing patch):

```sh
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/3cwh6y7qhya1rcyg7xq720kpk424hxkg-643938c805e671fa20adcf314b447f862b77bcda.patch?full_index=1
patching file README.md
patching file ci/azure-pipelines.yml
patching file pyproject.toml
patching file tests/test_asgi.py
applying patch /nix/store/ybs1ngn634cz8gy04f681jr3n17c6h02-29.patch
patching file README.md
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file README.md.rej
patching file ci/azure-pipelines.yml
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
2 out of 2 hunks ignored -- saving rejects to file ci/azure-pipelines.yml.rej
patching file ci/azure-pipelines.yml
patching file ci/azure-pipelines.yml
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
3 out of 3 hunks ignored -- saving rejects to file ci/azure-pipelines.yml.rej
patching file pyproject.toml
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
2 out of 2 hunks ignored -- saving rejects to file pyproject.toml.rej
patching file tests/test_asgi.py
Hunk #1 FAILED at 29.
1 out of 1 hunk FAILED -- saving rejects to file tests/test_asgi.py.rej
patching file tests/test_asgi.py
Hunk #2 FAILED at 29.
1 out of 2 hunks FAILED -- saving rejects to file tests/test_asgi.py.rej
patching file tests/test_asgi.py
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file tests/test_asgi.py.rej
patching file tests/test_asgi.py
```
