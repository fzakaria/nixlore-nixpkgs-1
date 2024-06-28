From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] convmv: add Darwin support, reformat & migrate to pkgs/by-name
Date: Fri, 28 Jun 2024 22:51:02 +0000
Message-ID: <321858.rc1659388942@nixpkgs.nixlore.dev>
In-Reply-To: <321858.rc1658285561@nixpkgs.nixlore.dev>
References: <321858@nixpkgs.nixlore.dev> <321858.rc1658285561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321858#discussion_r1659388942
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/convmv/package.nix b/pkgs/by-name/co/convmv/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  prePatch =
> +    lib.optionalString finalAttrs.doCheck ''
> +      tar -xf testsuite.tar
> +    ''
> +    + ''
> +      patchShebangs --host .
> +    '';

Yes, `testsuite.tar` contains `parsable_tester.pl` with the following shebang:

```perl
#!/usr/bin/perl
# this is just a simple test script for use in the convmv test suite and not
# made for general use
```

It needs to be patched, otherwise the tests fail:

```
Ready! I converted 19 files in 0 seconds.
parsable-test
./dotests.sh: line 153: ./parsable_tester.pl: not found
Unable to flush stdout: Broken pipe
parsable-test failed.
make: *** [Makefile:25: test] Error 1
```
