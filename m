From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.encodec: replace torch*-bin with torch*
Date: Wed, 11 Dec 2024 19:18:01 +0000
Message-ID: <364079.r2496624280@nixpkgs.nixlore.dev>
In-Reply-To: <364079@nixpkgs.nixlore.dev>
References: <364079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364079#pullrequestreview-2496624280
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Getting the same eval error locally.
```
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/joerg/.cache/nixpkgs-review/pr-364079/nixpkgs nixpkgs-overlays=/tmp/tmp9rf16d27 -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
error:
       … while querying the derivation named 'tts-0.20.2'

       … while evaluating the attribute 'out.outPath'
         at /home/joerg/.cache/nixpkgs-review/pr-364079/nixpkgs/lib/customisation.nix:352:13:
          351|             drvPath = assert condition; drv.${outputName}.drvPath;
          352|             outPath = assert condition; drv.${outputName}.outPath;
             |             ^
          353|           } //

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:44:19:
           43|       value = commonAttrs // {
           44|         outPath = builtins.getAttr outputName strict;
             |                   ^
           45|         drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'tts-0.20.2'
         whose name attribute is located at /home/joerg/.cache/nixpkgs-review/pr-364079/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'propagatedBuildInputs' of derivation 'tts-0.20.2'
         at /home/joerg/.cache/nixpkgs-review/pr-364079/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:390:7:
          389|       depsHostHostPropagated      = elemAt (elemAt propagatedDependencies 1) 0;
          390|       propagatedBuildInputs       = elemAt (elemAt propagatedDependencies 1) 1;
             |       ^
          391|       depsTargetTargetPropagated  = elemAt (elemAt propagatedDependencies 2) 0;

       … while evaluating the attribute 'out.outPath'
         at /home/joerg/.cache/nixpkgs-review/pr-364079/nixpkgs/lib/customisation.nix:352:13:
          351|             drvPath = assert condition; drv.${outputName}.drvPath;
          352|             outPath = assert condition; drv.${outputName}.outPath;
             |             ^
          353|           } //

       … while evaluating the attribute 'out.outPath'
         at /home/joerg/.cache/nixpkgs-review/pr-364079/nixpkgs/lib/customisation.nix:352:13:
          351|             drvPath = assert condition; drv.${outputName}.drvPath;
          352|             outPath = assert condition; drv.${outputName}.outPath;
             |             ^
          353|           } //

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:44:19:
           43|       value = commonAttrs // {
           44|         outPath = builtins.getAttr outputName strict;
             |                   ^
           45|         drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'python3.12-encodec-0.1.1'
         whose name attribute is located at /home/joerg/.cache/nixpkgs-review/pr-364079/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'propagatedBuildInputs' of derivation 'python3.12-encodec-0.1.1'
         at /home/joerg/.cache/nixpkgs-review/pr-364079/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:390:7:
          389|       depsHostHostPropagated      = elemAt (elemAt propagatedDependencies 1) 0;
          390|       propagatedBuildInputs       = elemAt (elemAt propagatedDependencies 1) 1;
             |       ^
          391|       depsTargetTargetPropagated  = elemAt (elemAt propagatedDependencies 2) 0;

       … while evaluating the attribute 'out.outPath'
         at /home/joerg/.cache/nixpkgs-review/pr-364079/nixpkgs/lib/customisation.nix:352:13:
          351|             drvPath = assert condition; drv.${outputName}.drvPath;
          352|             outPath = assert condition; drv.${outputName}.outPath;
             |             ^
          353|           } //

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:44:19:
           43|       value = commonAttrs // {
           44|         outPath = builtins.getAttr outputName strict;
             |                   ^
           45|         drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'python3.12-torchaudio-2.5.1'
         whose name attribute is located at /home/joerg/.cache/nixpkgs-review/pr-364079/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'TORCH_CUDA_ARCH_LIST' of derivation 'python3.12-torchaudio-2.5.1'

       … while calling anonymous lambda
         at /home/joerg/.cache/nixpkgs-review/pr-364079/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:584:11:
          583|     mapAttrs
          584|       (n: v: assert assertMsg (isString v || isBool v || isInt v || isDerivation v)
             |           ^
          585|         "The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `${n}` attribute is of type ${builtins.typeOf v}."; v)

       … in the condition of the assert statement
         at /home/joerg/.cache/nixpkgs-review/pr-364079/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:584:14:
          583|     mapAttrs
          584|       (n: v: assert assertMsg (isString v || isBool v || isInt v || isDerivation v)
             |              ^
          585|         "The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `${n}` attribute is of type ${builtins.typeOf v}."; v)

       … from call site
         at /home/joerg/.cache/nixpkgs-review/pr-364079/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:584:21:
          583|     mapAttrs
          584|       (n: v: assert assertMsg (isString v || isBool v || isInt v || isDerivation v)
             |                     ^
          585|         "The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `${n}` attribute is of type ${builtins.typeOf v}."; v)

       … while calling 'assertMsg'
         at /home/joerg/.cache/nixpkgs-review/pr-364079/nixpkgs/lib/asserts.nix:39:21:
           38|   # TODO(Profpatsch): add tests that check stderr
           39|   assertMsg = pred: msg: pred || builtins.throw msg;
             |                     ^
           40|

       … in the left operand of the OR (||) operator
         at /home/joerg/.cache/nixpkgs-review/pr-364079/nixpkgs/lib/asserts.nix:39:31:
           38|   # TODO(Profpatsch): add tests that check stderr
           39|   assertMsg = pred: msg: pred || builtins.throw msg;
             |                               ^
           40|

       … in the left operand of the OR (||) operator
         at /home/joerg/.cache/nixpkgs-review/pr-364079/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:584:66:
          583|     mapAttrs
          584|       (n: v: assert assertMsg (isString v || isBool v || isInt v || isDerivation v)
             |                                                                  ^
          585|         "The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `${n}` attribute is of type ${builtins.typeOf v}."; v)

       … in the left operand of the OR (||) operator
         at /home/joerg/.cache/nixpkgs-review/pr-364079/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:584:55:
          583|     mapAttrs
          584|       (n: v: assert assertMsg (isString v || isBool v || isInt v || isDerivation v)
             |                                                       ^
          585|         "The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `${n}` attribute is of type ${builtins.typeOf v}."; v)

       … in the left operand of the OR (||) operator
         at /home/joerg/.cache/nixpkgs-review/pr-364079/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:584:43:
          583|     mapAttrs
          584|       (n: v: assert assertMsg (isString v || isBool v || isInt v || isDerivation v)
             |                                           ^
          585|         "The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `${n}` attribute is of type ${builtins.typeOf v}."; v)

       … while calling the 'isString' builtin
         at /home/joerg/.cache/nixpkgs-review/pr-364079/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:584:32:
          583|     mapAttrs
          584|       (n: v: assert assertMsg (isString v || isBool v || isInt v || isDerivation v)
             |                                ^
          585|         "The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `${n}` attribute is of type ${builtins.typeOf v}."; v)

       … while calling the 'concatStringsSep' builtin
         at /home/joerg/.cache/nixpkgs-review/pr-364079/nixpkgs/pkgs/development/python-modules/torchaudio/default.nix:104:31:
          103|   env = {
          104|     TORCH_CUDA_ARCH_LIST = "${lib.concatStringsSep ";" torch.cudaCapabilities}";
             |                               ^
          105|   };

       error: attribute 'cudaCapabilities' missing
       at /home/joerg/.cache/nixpkgs-review/pr-364079/nixpkgs/pkgs/development/python-modules/torchaudio/default.nix:104:56:
          103|   env = {
          104|     TORCH_CUDA_ARCH_LIST = "${lib.concatStringsSep ";" torch.cudaCapabilities}";
             |                                                        ^
          105|   };
https://github.com/NixOS/nixpkgs/pull/364079 failed to build: Failed to list packages: nix-env failed with exit code 1
$ git worktree remove -f /home/joerg/.cache/nixpkgs-review/pr-364079/nixpkgs
nix-review pr 364079  292.25s user 27.12s system 98% cpu 5:23.24 total
```
