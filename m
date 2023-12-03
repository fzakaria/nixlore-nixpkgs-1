From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] pkgs/top-level/release-outpaths-parallel.nix 5x faster eval checks
Date: Sun, 03 Dec 2023 12:49:05 +0000
Message-ID: <269403.c1837470838@nixpkgs.nixlore.dev>
In-Reply-To: <269403@nixpkgs.nixlore.dev>
References: <269403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269403#issuecomment-1837470838
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Conceptually this PR works similarly to how [nix-eval-jobs](https://github.com/nix-community/nix-eval-jobs) works, just implemented as a pile of shell/nix instead of using the evaluator directly.

Conceptually nix-eval jobs works similarly to how this PR works, just implemented as a pile of C code instead of 99% pure Nix and a single call to `xargs`.

This PR has the following advantages:

- It works with any Nix interpreter, rather than being cppnix-specific.
- It has already been used to [build the entire release packageset](https://github.com/NixOS/nixpkgs/pull/268097) at larger-than-Hydra scale.
- It is in-tree as part of nixpkgs.

The last point is non-negotiable.  If you want your project to be used instead of this, you must first move it in-tree.  The goal is to have *fewer* out-of-monorepo CT pieces, not *more* of them.
