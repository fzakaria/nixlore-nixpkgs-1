From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsdPackages.libcxx: switch back to libcxxrt on FreeBSD
Date: Wed, 12 Jun 2024 03:42:16 +0000
Message-ID: <316249.c2162044937@nixpkgs.nixlore.dev>
In-Reply-To: <316249@nixpkgs.nixlore.dev>
References: <316249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316249#issuecomment-2162044937
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using `freebsd.libcxxrt` seems to result in infinite recursion when building using pkgCross tho `libcxxrt` is ok.

nix-build -A pkgsCross.x86_64-freebsd.hello --show-trace
```
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'hello-x86_64-unknown-freebsd-2.12.1'
         whose name attribute is located at /home/anna/src/nixpkgs.0/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'stdenv' of derivation 'hello-x86_64-unknown-freebsd-2.12.1'
         at /home/anna/src/nixpkgs.0/pkgs/stdenv/generic/make-derivation.nix:360:15:
          359|       args = attrs.args or ["-e" (attrs.builder or ./default-builder.sh)];
          360|       inherit stdenv;
             |               ^
          361|

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:19:19:
           18|       value = commonAttrs // {
           19|         outPath = builtins.getAttr outputName strict;
             |                   ^
           20|         drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'stdenv-linux'
         whose name attribute is located at /home/anna/src/nixpkgs.0/pkgs/stdenv/generic/default.nix:93:15

       … while evaluating attribute 'defaultNativeBuildInputs' of derivation 'stdenv-linux'
         at /home/anna/src/nixpkgs.0/pkgs/stdenv/generic/default.nix:127:9:
          126|       inherit initialPath shell
          127|         defaultNativeBuildInputs defaultBuildInputs;
             |         ^
          128|     }

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:19:19:
           18|       value = commonAttrs // {
           19|         outPath = builtins.getAttr outputName strict;
             |                   ^
           20|         drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'x86_64-unknown-freebsd-clang-wrapper-17.0.6'
         whose name attribute is located at /home/anna/src/nixpkgs.0/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'depsTargetTargetPropagated' of derivation 'x86_64-unknown-freebsd-clang-wrapper-17.0.6'
         at /home/anna/src/nixpkgs.0/pkgs/stdenv/generic/make-derivation.nix:386:7:
          385|       propagatedBuildInputs       = elemAt (elemAt propagatedDependencies 1) 1;
          386|       depsTargetTargetPropagated  = elemAt (elemAt propagatedDependencies 2) 0;
             |       ^
          387|

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:19:19:
           18|       value = commonAttrs // {
           19|         outPath = builtins.getAttr outputName strict;
             |                   ^
           20|         drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'libcxx-x86_64-unknown-freebsd-17.0.6'
         whose name attribute is located at /home/anna/src/nixpkgs.0/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'buildInputs' of derivation 'libcxx-x86_64-unknown-freebsd-17.0.6'
         at /home/anna/src/nixpkgs.0/pkgs/stdenv/generic/make-derivation.nix:378:7:
          377|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          378|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          379|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:19:19:
           18|       value = commonAttrs // {
           19|         outPath = builtins.getAttr outputName strict;
             |                   ^
           20|         drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'libcxxrt-x86_64-unknown-freebsd-14.0.0'
         whose name attribute is located at /home/anna/src/nixpkgs.0/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'stdenv' of derivation 'libcxxrt-x86_64-unknown-freebsd-14.0.0'
         at /home/anna/src/nixpkgs.0/pkgs/stdenv/generic/make-derivation.nix:360:15:
          359|       args = attrs.args or ["-e" (attrs.builder or ./default-builder.sh)];
          360|       inherit stdenv;
             |               ^
          361|

       error: infinite recursion encountered
```
