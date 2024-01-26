From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] magma: general fixups
Date: Fri, 26 Jan 2024 10:02:59 +0000
Message-ID: <283777.c1911784470@nixpkgs.nixlore.dev>
In-Reply-To: <283777@nixpkgs.nixlore.dev>
References: <283777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283777#issuecomment-1911784470
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Madouura would you have an opportunity to test this to make sure nothing breaks on the ROCm side as a result of these changes? Bonus points if the test executables also work!

Looks like the ``magma-hip`` version is having some trouble at the install phase.
I suspect these lines, but could also be the install script itself:
```nix
    # Copy the files
    ''
      install -Dm755 ../testing/run_{tests,summarize}.py -t "$test/bin/"
      install -Dm755 ./testing/testing_* -t "$test/bin/"
      install -Dm755 ./sparse/testing/testing_* -t "$test/bin/"
      install -Dm755 ./lib/libtester.so ./lib/liblapacktest.so -t "$test/lib/"
    ''
```

```console
magma> -- Installing: /nix/store/fra4h3nl53f699sjs9cv4v36yb8cd4vx-magma-2.7.2/include/magmasparse_s.h
magma> -- Installing: /nix/store/fra4h3nl53f699sjs9cv4v36yb8cd4vx-magma-2.7.2/include/magmasparse_types.h
magma> -- Installing: /nix/store/fra4h3nl53f699sjs9cv4v36yb8cd4vx-magma-2.7.2/include/magmasparse_z.h
magma> -- Installing: /nix/store/fra4h3nl53f699sjs9cv4v36yb8cd4vx-magma-2.7.2/include/magmasparse_zc.h
magma> -- Installing: /nix/store/fra4h3nl53f699sjs9cv4v36yb8cd4vx-magma-2.7.2/include/magma_param.mod
magma> -- Installing: /nix/store/fra4h3nl53f699sjs9cv4v36yb8cd4vx-magma-2.7.2/include/magma.mod
magma> -- Installing: /nix/store/fra4h3nl53f699sjs9cv4v36yb8cd4vx-magma-2.7.2/include/magma_sfortran.mod
magma> -- Installing: /nix/store/fra4h3nl53f699sjs9cv4v36yb8cd4vx-magma-2.7.2/include/magma_dfortran.mod
magma> -- Installing: /nix/store/fra4h3nl53f699sjs9cv4v36yb8cd4vx-magma-2.7.2/include/magma_cfortran.mod
magma> -- Installing: /nix/store/fra4h3nl53f699sjs9cv4v36yb8cd4vx-magma-2.7.2/include/magma_zfortran.mod
magma> -- Installing: /nix/store/fra4h3nl53f699sjs9cv4v36yb8cd4vx-magma-2.7.2/include/magmablas_sfortran.mod
magma> -- Installing: /nix/store/fra4h3nl53f699sjs9cv4v36yb8cd4vx-magma-2.7.2/include/magmablas_dfortran.mod
magma> -- Installing: /nix/store/fra4h3nl53f699sjs9cv4v36yb8cd4vx-magma-2.7.2/include/magmablas_cfortran.mod
magma> -- Installing: /nix/store/fra4h3nl53f699sjs9cv4v36yb8cd4vx-magma-2.7.2/include/magmablas_zfortran.mod
magma> -- Installing: /nix/store/fra4h3nl53f699sjs9cv4v36yb8cd4vx-magma-2.7.2/lib/pkgconfig/magma.pc
magma> install: missing file operand
magma> Try 'install --help' for more information.
magma> /nix/store/bknngadwym46j65qs14ic2w79rpav888-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
```

Should ``install -Dm755 ../testing/run_{tests,summarize}.py -t "$test/bin/"`` be ``install -Dm755 ./testing/run_{tests,summarize}.py -t "$test/bin/"``?
