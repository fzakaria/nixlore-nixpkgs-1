From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python312Packages.mpi4py: 3.1.6 -> 3.1.6-unstable-2024-07-08; rewrite
Date: Tue, 16 Jul 2024 07:02:32 +0000
Message-ID: <327444.c2230168847@nixpkgs.nixlore.dev>
In-Reply-To: <327444@nixpkgs.nixlore.dev>
References: <327444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327444#issuecomment-2230168847
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@markuskowa I iterated the direct reverse dependencies of mpi4py and here's what I learned:

- https://github.com/precice/python-bindings/pull/101 - upstream issue of `pyprecice` with mpi4py
- https://hydra.nixos.org/build/265557130 and https://hydra.nixos.org/build/265551844 indicate that `python31{1,2}Packages.hoomd-blue` is broken regardless of the mpi4py dependency.

Besides the above, all packages that _now_ don't depend on mpi4py build fine. Once ofborg finishes evaluation I will run `nixpkgs-review` and mark this PR as ready for review.
