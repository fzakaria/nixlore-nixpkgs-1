From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pkgs/top-level/stage.nix: add crossStdenv
Date: Sun, 20 Jul 2025 11:23:33 +0000
Message-ID: <410056.rc2217770787@nixpkgs.nixlore.dev>
In-Reply-To: <410056.patch.cb8e53e27013@nixpkgs.nixlore.dev>
References: <410056@nixpkgs.nixlore.dev> <410056.patch.cb8e53e27013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410056#discussion_r2217770787
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
> @@ -131,6 +131,17 @@ software floating point emulation.  `libgcc` would be a "target→ *" dependency
>  
>  Some frequently encountered problems when packaging for cross-compilation should be answered here. Ideally, the information above is exhaustive, so this section cannot provide any new information, but it is ludicrous and cruel to expect everyone to spend effort working through the interaction of many features just to figure out the same answer to the same common problem. Feel free to add to this list!
>  
> +#### How do I cross compile in nixpkgs? {#cross-qa-cross-compile-in-nixpkgs}
> +Since NixOS 25.05, package sets such as `pkgsLLVM`, `pkgsMusl`, and `pkgsCross` have been moved into being labeled as variants. Future NixOS releases will disable the use of variants in nixpkgs. This is due to the increased evaluation since variants create a new nixpkgs instance atop the existing one. NixOS 24.11 introduces a feature called `crossStdenv`, this is a set of stdenv's for cross compiling without instantiating a new nixpkgs instance. `crossStdenv` contains a recursive attribute set called `predicated` and provides boolean options to a platform attribute set. It also contains `libcs` which is an attribute set of libc's that can be utilized. Finally, the recursive attribute set contains `configs` and `native`. `configs` is a set of attribute sets which contains stdenv's for each platform target that is supported for cross compiling. An example of the new pattern for something like `pkgsCross.wasi32.hello` would be:

Please use one sentence per line here, too, otherwise it's really hard to comment nicely on each sentence.

```suggestion
#### How do I cross compile in nixpkgs? {#cross-qa-cross-compile-in-nixpkgs}

Since NixOS 25.05, package sets such as `pkgsLLVM`, `pkgsMusl`, and `pkgsCross` have been labeled as variants. Future NixOS releases will disallow the use of variants in nixpkgs. This is due to the increased evaluation time since each variant creates a new nixpkgs instance. NixOS 25.11 introduces `crossStdenv`, which is a set of stdenvs for cross compiling without instantiating a new nixpkgs instance. It contains a recursive attribute set `predicated` and provides boolean options to a platform attribute set. It also contains `libc` which is an attribute set of libcs that can be utilized. Finally, it contains `configs` and `native`. `configs` is a set of attribute sets which contains stdenvs for each platform target that is supported for cross compiling. An example of the new pattern for something like `pkgsCross.wasi32.hello` would be:
```

(I put a few smaller changes in this, but it won't be highlighted due to everything being on one line here ... :/)

It mentions `native` but doesn't explain it.
