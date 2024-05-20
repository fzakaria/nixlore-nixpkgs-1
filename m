From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Mon, 20 May 2024 18:51:53 +0000
Message-ID: <294504.c2121015736@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2121015736
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On the LTO issue, if you don't wanna wait on the Darwin LTO fixes, you could try linking with lld (llvmPackages.bintools). That has fixed -flto support for me in other (non-nixpkgs) derivations on Darwin.

Ah... we have this:

```nix
    stdenv' =
      if jitSupport then
        overrideCC llvmPackages.stdenv (llvmPackages.stdenv.cc.override {
          # LLVM bintools are not used by default, but are needed to make -flto work below.
          bintools = llvmPackages.bintools;
        })
      else
        stdenv;
```

But that only applies to the jit-enabled case.

I think you only tried to build `libpq` before, @szlend. Could you try to build `postgresql_jit` on this branch? If your theory is right, this should work on darwin - and then I would just need to use the same logic to apply whenever clang is used, not just in the jitSupport case.
