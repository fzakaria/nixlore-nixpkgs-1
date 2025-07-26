From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/87] haskellPackages: stackage LTS 23.24 -> LTS 23.27
Date: Sat, 26 Jul 2025 05:21:00 +0000
Message-ID: <424162.c3121308084@nixpkgs.nixlore.dev>
In-Reply-To: <424162@nixpkgs.nixlore.dev>
References: <424162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424162#issuecomment-3121308084
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `oama` is broken because it's using `ghc912`, in which cabal packages are broken.
```console
Failures:

  libraries/process/System/Process/Common.hs:239:16: 
  1) Cabal.Options.replOnlyOptions is the set of options that are unique to 'cabal repl'
       uncaught exception: IOException of type NoSuchThing
       cabal: readCreateProcess: posix_spawnp: does not exist (No such file or directory)

  To rerun use: --match "/Cabal.Options/replOnlyOptions/is the set of options that are unique to 'cabal repl'/" --seed 465951121

  libraries/process/System/Process/Common.hs:239:16: 
  2) Cabal.Options.rejectUnsupportedOptions produces error messages that are consistent with 'cabal repl'
       uncaught exception: IOException of type NoSuchThing
       cabal: rawSystem: posix_spawnp: does not exist (No such file or directory)

  To rerun use: --match "/Cabal.Options/rejectUnsupportedOptions/produces error messages that are consistent with 'cabal repl'/" --seed 465951121

  libraries/process/System/Process/Common.hs:239:16: 
  3) Cabal.Options.rejectUnsupportedOptions, with --list-options, lists supported command-line options
       uncaught exception: IOException of type NoSuchThing
       cabal: readCreateProcess: posix_spawnp: does not exist (No such file or directory)

  To rerun use: --match "/Cabal.Options/rejectUnsupportedOptions/with --list-options/lists supported command-line options/" --seed 465951121

  libraries/process/System/Process/Common.hs:239:16: 
  4) Cabal.Paths.paths returns the path to 'ghc'
       uncaught exception: IOException of type NoSuchThing
       cabal: readCreateProcess: posix_spawnp: does not exist (No such file or directory)

  To rerun use: --match "/Cabal.Paths/paths/returns the path to 'ghc'/" --seed 465951121

  libraries/process/System/Process/Common.hs:239:16: 
  5) Cabal.Paths.paths returns the path to 'ghc-pkg'
       uncaught exception: IOException of type NoSuchThing
       cabal: readCreateProcess: posix_spawnp: does not exist (No such file or directory)

  To rerun use: --match "/Cabal.Paths/paths/returns the path to 'ghc-pkg'/" --seed 465951121

  libraries/process/System/Process/Common.hs:239:16: 
  6) Cabal.Paths.paths returns the path to Cabal's cache directory
       uncaught exception: IOException of type NoSuchThing
       cabal: readCreateProcess: posix_spawnp: does not exist (No such file or directory)

  To rerun use: --match "/Cabal.Paths/paths/returns the path to Cabal's cache directory/" --seed 465951121

  libraries/process/System/Process/Common.hs:239:16: 
  7) Cabal.ReplOptions.options is the list of documented 'repl' options
       uncaught exception: IOException of type NoSuchThing
       cabal: readCreateProcess: posix_spawnp: does not exist (No such file or directory)

  To rerun use: --match "/Cabal.ReplOptions/options/is the list of documented 'repl' options/" --seed 465951121

  libraries/process/System/Process/Common.hs:239:16: 
  8) Cabal.ReplOptions.options is consistent with 'cabal repl --list-options'
       uncaught exception: IOException of type NoSuchThing
       cabal: readCreateProcess: posix_spawnp: does not exist (No such file or directory)

  To rerun use: --match "/Cabal.ReplOptions/options/is consistent with 'cabal repl --list-options'/" --seed 465951121

Randomized with seed 465951121

Finished in 19.4124 seconds
207 examples, 8 failures
Test suite spec: FAIL
Test suite logged to: dist/test/doctest-0.24.2-spec.log
0 of 1 test suites (0 of 1 test cases) passed.
```
