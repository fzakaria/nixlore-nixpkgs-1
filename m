From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] topiary: 0.3.0 -> 0.5.1
Date: Fri, 13 Dec 2024 21:34:42 +0000
Message-ID: <359145.c2542418786@nixpkgs.nixlore.dev>
In-Reply-To: <359145@nixpkgs.nixlore.dev>
References: <359145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359145#issuecomment-2542418786
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the culprit. Two vendored files:

```
git/036226e5edb410aec004cc7ac0f4b2014dd04a0e/examples/dune/ci/setup-dkml/pc/setup-dkml-windows_x86.ps1
git/036226e5edb410aec004cc7ac0f4b2014dd04a0e/examples/dune/ci/setup-dkml/pc/setup-dkml-windows_x86_64.ps1
```

get different hashes depending on which machine downloads them. Everything else is the same. I think the problem is that they are UTF-16 files, and somehow their endianness changes (little-endian for `bk599...qXg=`, big-endian for `o3Y37...ArY=`).

It is a bit sad because these files are only here for `tree-sitter-ocaml`, and specifically only in a submodule `examples/dune` and specifically only needed for CI of that example. The files have also actually been removed from Dune in July (https://github.com/ocaml/dune/pull/10749).

For this one PR, a hacky solution consists in converting those files to eg. little-endian systematically (since that's what most architectures work with anyway nowadays), with something like:
```nix
depsExtraArgs.postBuild = ''
  for file in \
    $out/git/036226e5edb410aec004cc7ac0f4b2014dd04a0e/examples/dune/ci/setup-dkml/pc/setup-dkml-windows_x86*.ps1
  do
    ${iconv}/bin/iconv -f UTF-16BE -t UTF16LE "$file" > tmp && mv tmp "$file"
  done
'';
```
(Edit: this piece of code is not good; see later or the diff for one that actually works.)

However, this feels like a very wrong solution, for two major reasons:

- We seem to be cloning a loooot of things for nothing (all the examples of tree-sitter-ocaml), so probably we could in fact not clone subdirectories of tree-sitter-ocaml in Topiary, and update `fetch-cargo-vendor-util.py` so that it follows these instructions. I have been complaining regularly that entering the Topiary Nix shell was taking forever because of much fetching, so that would actually help, and it might improve build time of some other Rust projects.

- `fetch-cargo-vendor-util.py` does not seem to do much magic, and mostly it calls `nix-prefetch-git` to clone git repositories and their submodules. So.... is there a bug in there to be found? Sadly, I haven't managed to get two calls of `nix-prefetch-git` on https://github.com/ocaml/dune.git that would return different hashes, but I will keep trying. Also, there is something to understand about what causes `nix-prefetch-git` to behave differently? Network stuff? Weird temporary filesystems? Maybe in some cases we normalise to the current architecture while in others we keep the original file?

To be continued.
