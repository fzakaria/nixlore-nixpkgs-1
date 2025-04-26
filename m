From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.llvmPackages: document adding a patch
Date: Sat, 26 Apr 2025 15:46:11 +0000
Message-ID: <400854.rc2061410489@nixpkgs.nixlore.dev>
In-Reply-To: <400854.patch.cd0972d3eee4@nixpkgs.nixlore.dev>
References: <400854@nixpkgs.nixlore.dev> <400854.patch.cd0972d3eee4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400854#discussion_r2061410489
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/README.md b/pkgs/development/compilers/llvm/README.md
> @@ -77,3 +77,22 @@ Instead of applying the patches to the worktree per the above instructions, one
> [...]
> +## Adding a patch
> +
> +To add an LLVM patch in the Nixpkgs tree,
> +
> +1. Put the patch in the corresponding directory (`<VERSION>/<PACKAGE>`).
> +
> +   _Example_: If you want your patch to apply to clang version 12 (and, optionally, later versions), put it in `./12/clang`.
> +2. Add the patch to the `patches` argument of the corresponding package in `./common`, guarded by a `lib.optional` or `lib.optionals` with the desired version constraints, passed through the `getVersionFile` function.

```suggestion
2. Add the patch to the `patches` argument of the corresponding package in `./common`, guarded by a `lib.optionals` with the desired version constraints, passed through the `getVersionFile` function.
```

Some people get unhappy about `lib.optional`, so probably best to point people in the direction that's more likely to get through review easily.
