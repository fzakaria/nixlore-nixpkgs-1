From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.llvmPackages_19.compiler-rt
Date: Mon, 05 Aug 2024 22:46:31 +0000
Message-ID: <329838.c2270046299@nixpkgs.nixlore.dev>
In-Reply-To: <329838@nixpkgs.nixlore.dev>
References: <329838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329838#issuecomment-2270046299
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It's reproducible by building `llvmPackages_git.compiler-rt-no-libc` at version `20.0.0-unstable-2024-07-28`:
> 
> Interesting, I wasn't using no-libc I think but I was doing it under pkgsLLVM and on aarch64-linux.
> 
> > Building version `19.0.0-unstable-2024-07-21` works fine:
> 
> That version doesn't look right.

Really? It seems to be the [right version name](https://github.com/NixOS/nixpkgs/commit/3827d51c23b9799323c180bc0d528b80ef365ad9). Also, I have good news! Following the [advice in the PR that introduced this issue](https://github.com/llvm/llvm-project/pull/92456#issuecomment-2118873554), I tried adding `"-DCOMPILER_RT_BUILD_CTX_PROFILE=OFF"` to `cmakeFlags`, and it works:

```
nix-repl> :b inputs.nixpkgs.legacyPackages.x86_64-linux.llvmPackages_git.compiler-rt-no-libc.overrideAttrs (oldAttrs: rec {cmakeFlags = oldAttrs.cmakeFlags ++ ["-DCOMPILER_RT_BUILD_CTX_PROFILE=OFF"];})

This derivation produced the following outputs:
  dev -> /nix/store/05jxdgmfprz3xq0zgxv92l9qwwxn3bxs-compiler-rt-20.0.0-unstable-2024-07-28-dev
  out -> /nix/store/kad5xwg4j1j22j6mz8jczj6szji79318-compiler-rt-20.0.0-unstable-2024-07-28
```
