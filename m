From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Sat, 14 Sep 2024 11:29:07 +0000
Message-ID: <303849.rc1759720913@nixpkgs.nixlore.dev>
In-Reply-To: <303849@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#discussion_r1759720913
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/top-level/default.nix b/pkgs/test/top-level/default.nix
> @@ -44,4 +44,85 @@ lib.recurseIntoAttrs {
> [...]
> +      assert lib.all (sys: isNoop [ "pkgsCross" sys ] "pkgsMusl") allMuslExamples;
> +      assert lib.all (sys: isNoop [ "pkgsCross" sys ] "pkgsLLVM") allLLVMExamples;
> +
> +      assert isComposable "pkgsExtraHardening";
> +      assert isComposable "pkgsLLVM";
> +      assert isComposable "pkgsArocc";
> +      # TODO: unexpected argument 'bintools'
> +      # assert isComposable "pkgsZig";

I rebased this over the addition of `pkgsArocc` and `pkgsZig` and found that currently `pkgsZig.pkgsExtraHardening.stdenv` is broken:

```
       error: function 'anonymous lambda' called with unexpected argument 'bintools'
       at pkgs/development/compilers/zig/cc.nix:1:1:
```

@RossComputerGuy is this combination something that even makes sense? I wasn't able to figure out quickly how to fix it.
