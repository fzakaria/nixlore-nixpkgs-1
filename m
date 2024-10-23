From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ruff missing python library
Date: Wed, 23 Oct 2024 06:07:01 +0000
Message-ID: <350608.c2430992068@nixpkgs.nixlore.dev>
In-Reply-To: <350608@nixpkgs.nixlore.dev>
References: <350608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350608#issuecomment-2430992068
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how that helps. the base package side-steps maturin entirely. The base module will not build the python files or build `pyc` until we move to maturin.
 
 We could use `toPythonModule`, but we'll still need to move from buildRust to buildPython + maturin (we won't need to move from `pkgs/by-name` to `pkgs/development/python-modules` and not need the alias).
