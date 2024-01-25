From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pwlf: init at 2.2.1
Date: Thu, 25 Jan 2024 16:07:43 +0000
Message-ID: <283448.c1910518407@nixpkgs.nixlore.dev>
In-Reply-To: <283448@nixpkgs.nixlore.dev>
References: <283448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283448#issuecomment-1910518407
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review! OK it's a bit wierd, the aarch64-darwin builds fails, due to an attribute not found:

```
Cannot nix-instantiate `python311Packages.pwlf.passthru.tests' because:
error: attribute 'tests' in selection path 'python311Packages.pwlf.passthru.tests' not found
Cannot nix-instantiate `python311Packages.pydoe.passthru.tests' because:
error:
       … while calling 'func'
         at /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/macstadium-m1-44911104/pkgs/development/interpreters/python/passthrufun.nix:26:20:
           25|       valid = value: pythonPackages.hasPythonModule value || providesSetupHook value || lib.elem value exceptions;
           26|       func = name: value:
             |                    ^
           27|         if lib.isDerivation value then
       … from call site
         at /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/macstadium-m1-44911104/pkgs/development/interpreters/python/passthrufun.nix:27:12:
           26|       func = name: value:
           27|         if lib.isDerivation value then
             |            ^
           28|           lib.extendDerivation (valid value || throw "${name} should use `buildPythonPackage` or `toPythonModule` if it is to be part of the Python packages set.") {} value
       … while calling 'isDerivation'
         at /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/macstadium-m1-44911104/lib/attrsets.nix:780:5:
          779|     # Value to check.
          780|     value: value.type or null == "derivation";
             |     ^
          781|
       … from call site
         at /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/macstadium-m1-44911104/pkgs/top-level/python-packages.nix:10353:11:
        10352|     inherit (pkgs) graphviz;
        10353|   };
             |           ^
        10354|
       … while calling 'callPackageWith'
         at /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/macstadium-m1-44911104/lib/customisation.nix:153:35:
          152|   */
          153|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          154|     let
       … from call site
         at /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/macstadium-m1-44911104/lib/customisation.nix:166:10:
          165|         # Filter out arguments that have a default value
          166|         (filterAttrs (name: value: ! value)
             |          ^
          167|         # Filter out arguments that would be passed
       … while calling 'filterAttrs'
         at /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/macstadium-m1-44911104/lib/attrsets.nix:419:5:
          418|     # The attribute set to filter
          419|     set:
             |     ^
          420|     listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));
       … from call site
         at /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/macstadium-m1-44911104/lib/customisation.nix:156:15:
          155|       f = if isFunction fn then fn else import fn;
          156|       fargs = functionArgs f;
             |               ^
          157|
       … while calling 'functionArgs'
         at /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/macstadium-m1-44911104/lib/trivial.nix:450:18:
          449|   */
          450|   functionArgs = f:
             |                  ^
          451|     if f ? __functor
       error: getting status of '/private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/macstadium-m1-44911104/pkgs/development/python-modules/pydoe': No such file or directory
error: attribute 'pwlf' in selection path 'python311Packages.pwlf' not found
       Did you mean one of clf, ply, pulp or pyld
```

The x86_64 darwin build doesn't fail though, so I'll count on that.
