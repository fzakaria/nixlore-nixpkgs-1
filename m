From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaxlib-bin: cudatoolkit -> redist packages
Date: Sun, 18 Feb 2024 21:37:19 +0000
Message-ID: <288829.rc1493851805@nixpkgs.nixlore.dev>
In-Reply-To: <288829.rc1489878965@nixpkgs.nixlore.dev>
References: <288829@nixpkgs.nixlore.dev> <288829.rc1489878965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288829#discussion_r1493851805
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/test_cuda.py b/pkgs/development/python-modules/jaxlib/test_cuda.py

I suppose `withPackages` only creates a wrapper that runs the interpreter with an extended `PYTHONPATH`, not `PATH`? How does jax(lib) run `ptxas`?

If it expects it on the `PATH` we could probably put `getBin cuda_nvcc` in `propagatedBuildInputs` (not too sure this would work but I expect it to)

We could patch jax(lib)'s sources to run `ptxas` by its absolute path under `getBin cuda_nvcc`
