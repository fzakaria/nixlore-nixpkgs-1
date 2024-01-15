From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.xattr: 0.10.1 -> 1.0.0
Date: Mon, 15 Jan 2024 04:22:53 +0000
Message-ID: <270378.c1891280192@nixpkgs.nixlore.dev>
In-Reply-To: <270378@nixpkgs.nixlore.dev>
References: <270378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270378#issuecomment-1891280192
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `poetry`:
```
/private/tmp/nix-build-python3.11-poetry-1.7.1.drv-0/source
Finished executing pypaBuildPhase
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for poetry-1.7.1-py3-none-any.whl
  - xattr<0.11.0,>=0.10.0 not satisfied by version 1.0.0
```
There's a commit that bumps `xattr` for it that is not released yet:

* https://github.com/python-poetry/poetry/commit/2963d748a174e09dca579d4ac6cd65b31f65170a

cc @dotlambda
