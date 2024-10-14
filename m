From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.triton*: 2.1.0 -> 3.0.0
Date: Mon, 14 Oct 2024 18:24:05 +0000
Message-ID: <328247.c2411955895@nixpkgs.nixlore.dev>
In-Reply-To: <328247@nixpkgs.nixlore.dev>
References: <328247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328247#issuecomment-2411955895
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A rather delayed update:
- Rebased/updated the patches related to triton's discovering of nvcc, ptxas, cudart, et cetera
- Added a simple-ish relatively dependency-free passthru test based on triton's tutorials (almost entirely a copy-paste work but afaiu upstream is mit licensed so the reference should suffice to keep people happy?): `nix run -f "<nixpkgs>" python3Packages.triton.tests.axpy-cuda` or `nix build -f "<nixpkgs>" python3Packages.triton.tests.axpy-cuda.gpuCheck`. The approach I've taken is that we build an extra copy of pytorch - without triton, so that it can be cached and reused between triton rebuilds. If/when hydra cache migrates to tvix-store this should be cheap
- I noticed `pythonImportsCheck` no longer suffers from the circular dependency and recovered that branch
- I tried running pytest naively and it said at least one of rocm or cuda must be present, so I moved it into `python3Packages.triton.gpuCheck` which depends on the `programs.nix-required-mounts` nixos config (`requiredSystemFeatures = [ "cuda" ]`). I currently observe about 20 tests failing and spitting out junk: https://gist.github.com/SomeoneSerge/f9bd9ececc3a16438bd087edadf0fef4
