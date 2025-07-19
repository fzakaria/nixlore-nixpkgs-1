From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pymupdf: fix "mupdf not found" import error
Date: Sat, 19 Jul 2025 08:49:20 +0000
Message-ID: <334596.c3092178964@nixpkgs.nixlore.dev>
In-Reply-To: <334596@nixpkgs.nixlore.dev>
References: <334596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334596#issuecomment-3092178964
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > This PR actually fixes the import error, since `withPackages` now picks up the Python module from mupdf-cxx, but I would still like to see another approach in the pymupdf module which just copies the `mupdf` module into the output of the `pymupdf` derivation. This also ensures compatibility with pyproject.nix / uv2nix (since that uses its own approach for dependency resolution) and would be more in line with how the upstream PyPI package works. See this PR for that solution: #352845

Wouldn't uv2nix then have the same problem for any other python package that use the nixpkgs way to depend on native packages? Or is there something special about pymupdf here. 

My opinion is that we should be consistent within nixpkgs, and I believe the rest of nixpkgs uses the `toPythonModule` way of depending on python modules provided by native packages.
