From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-install` cannot install `nixos-test-driver` package with fileset src
Date: Sun, 15 Sep 2024 17:47:15 +0000
Message-ID: <334098.c2351698531@nixpkgs.nixlore.dev>
In-Reply-To: <334098@nixpkgs.nixlore.dev>
References: <334098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334098#issuecomment-2351698531
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I came a lot closer to the root cause.  Here's what I observed by placing `trace` calls throughout `lib/fileset/*` and `lib/sources.nix`:

*   The fileset turns up as empty directory because the `nonEmtpy` filter function in `lib/fileset/internal.nix` (defined as part of `_toSourceFilter`) constantly returns `false`.
*   The reason for this is that the paths handed over to `nonEmpty` are *not* subpaths of the base path (that is transported in `fileset._internalBaseComponents`).
*   This is apprently caused by `builtins.path`.  That function is called indirectly from `fileset.toSource` (via lib.sources.cleanSourceWith`).  It is supposed to call the filter function for each directory entry within its root path (that is the base path from the fileset), however:
*   If the base path is part of a nix store path that is present in `/nix/store` *and* in `/mnt/nix/store`, the base path is `/nix/store/hash-somewhere/base`, but  the path that is given to the filter is `/mnt/nix/store/hash-somewhere/base/some-file`.  The fileset's filter function correcly rejects that file as it is not a subpath of the base path.

So it appears that the second nix store that is given by `--store` very much contributes to the problem, whereas symlinks seem to be unrelated.  Note that `builtins.filterSource` has the same behaviour.

To me this feels like a bug in `builtins.path`.  I opened a bug report over at the Nix repository: https://github.com/NixOS/nix/issues/11503 .  Depending on how it is assessed there I will close the report at hand.

Unfortunatelly I currently don't see a proper workaround for this problem, particularly none that might be implemented within the fileset library to make things like `fileset.toSource { root = ./.; fileset = ...; }` work reliably in the face of the `--store` argument.
