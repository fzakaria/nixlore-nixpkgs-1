From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests: eval and build more tests
Date: Mon, 29 Sep 2025 21:02:47 +0000
Message-ID: <405702.c3349047143@nixpkgs.nixlore.dev>
In-Reply-To: <405702@nixpkgs.nixlore.dev>
References: <405702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405702#issuecomment-3349047143
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

33964ab8ba0d110bdeeea6e51bcab74fd224990d `tests: recurse into more attrs` somehow broke `maintainers/scripts/rebuild-amount.sh` script. Now it can't diff anything at all:

```
$ ./maintainers/scripts/rebuild-amount.sh HEAD^
...
Estimating rebuild amount by counting changed Hydra jobs (parallel=unset).
error:
       … while evaluating the attribute 'tests'
       … while evaluating the attribute 'cc-wrapper'
       … while evaluating the attribute 'gccTests'
       … while evaluating the attribute 'gccMultiStdenv'
       … while evaluating the attribute 'x86_64-darwin'
...
       error: evaluation aborted with the following error message: 'cannot find attribute 'tests.cc-wrapper.gccTests.gccMultiStdenv''
```

I think it's because `tests.cc-wrapper.gccTests.gccMultiStdenv.x86_64-darwin` is subtly broken when evaluated on `x86_64-linux` host. This attribute used not to exist, but now it's incorrect.

Reproducer:

```
$ nix eval --impure --expr 'with import pkgs/top-level/release.nix {}; builtins.attrNames tests.cc-wrapper.gccTests.gccMultiStdenv.x86_64-darwin or "NONE"'
error:
       … while calling the 'attrNames' builtin
         at «string»:1:44:
            1| with import pkgs/top-level/release.nix {}; builtins.attrNames tests.cc-wrapper.gccTests.gccMultiStdenv.x86_64-darwin or "NONE"
             |                                            ^

       … while evaluating the attribute 'cc-wrapper.gccTests.gccMultiStdenv.x86_64-darwin'
         at lib/attrsets.nix:988:47:
          987|   */
          988|   nameValuePair = name: value: { inherit name value; };
             |                                               ^
          989|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: evaluation aborted with the following error message: 'cannot find attribute 'tests.cc-wrapper.gccTests.gccMultiStdenv''
```

It used to return `"NONE"` before the change.

I think the change somehow affects `hostPlatform` used in `pkgs/test/default.nix`:

```
      gccTests =
        let
          pkgSets = lib.pipe (attrNames pkgs) (
            [
              (filter (lib.hasPrefix "gcc"))
              (filter (lib.hasSuffix "Stdenv"))
              (filter (n: n != "gccCrossLibcStdenv"))
             # ...
            ]
            ++
              lib.optionals
                (
                  !(
                    (stdenv.buildPlatform.isLinux && stdenv.buildPlatform.isx86_64)
                    && (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64)
                  )
                )
                [
                  (filter (n: !lib.hasSuffix "MultiStdenv" n))
                ]
          );
        in
        lib.genAttrs pkgSets (name: callPackage ./cc-wrapper { stdenv = pkgs.${name}; });
```

Here `(filter (n: !lib.hasSuffix "MultiStdenv" n))` is supposed to filter out the attribute on non-linux, but it does not as `stdenv.buildPlatform` is the eval platform, not the target platform. I think it's expected to be target platform, but recursion change somehow swallowed it (or exposed bad hydra job definition?).
