From: "jmickelin" <jmickelin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freecad: customize does not support macro addons
Date: Sat, 07 Dec 2024 14:53:08 +0000
Message-ID: <362835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362835
X-GitHub-Login: jmickelin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

#347776 adds a `customize` function to `freecad`, allowing the user to install addons to FreeCAD in a Nix-friendly way. However, it does not work for addons distributed as Macros.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Add a `.FCMacro` file as a module in `freecad.customize`. In this example, I'm using my own macro available [here](https://gist.github.com/jmickelin/1e89a506da0de59cff3a530af34efd2e):
  ```nix
  freecad.customize {
    modules = [
      (pkgs.stdenv.mkDerivation {
        name = "freecad-macros";
  
        src = pkgs.fetchurl {
          url = "https://gist.github.com/jmickelin/1e89a506da0de59cff3a530af34efd2e/raw/9436437bc97bdca88232a7732178abc4aec7b23c/exportmultiple.py";
          hash = "sha256-MBzOO5zwMgtsPHaInVzDVtEL9FCDxVgV9MHDalSybIA=";
        };

        dontUnpack = true;

        installPhase = ''
          mkdir $out
          cp $src $out/exportmultiple.FCMacro
        '';
      })
    ];
  }
  ```

2. Confirm that the `freecad.customize` wrapper successfully added the above derivation's store path as a `--module-path` argument:
  ```sh
  $ cat $(which freecad)
  #! /nix/store/0irlcqx2n3qm6b1pc9rsd2i8qpvcccaj-bash-5.2p37/bin/bash -e
  exec -a "$0" "/nix/store/can425gh64qh656q84r3szls4p35l2f5-freecad-1.0.0/bin/FreeCAD"  --module-path /nix/store/hvfsj923pdghj8zp71hvizxknxz0y39a-freecad-macros "$@" 
  ```

3. Start FreeCAD and check `Toolbar > Macro > Macros...`. Neither "User Macros" or "System Macros" lists the macro.
 
## Expected behavior

The macro should show up, ideally under "System Macros". For clarity, macro dependencies might belong in a separate `macros` parameter in `freecad.customize`, rather than reusing `modules`.

## Additional context

FreeCAD does support installing macros system-wide, but it checks only one specific directory relative to the location of the executable. This location is something akin to `/usr/lib/freecad/Macro/` on FHS systems. 

The path can be determined by running `App.getHomePath()` from the Python console within FreeCAD, as described [here](https://wiki.freecad.org/Std_DlgMacroExecute#System_macros). On Nix, this resolves to the Nix store path of the (unwrapped) FreeCAD package:
```python
>>> App.getHomePath()
'/nix/store/can425gh64qh656q84r3szls4p35l2f5-freecad-1.0.0/'
```

Since the path refers to the unwrapped package, adding anything there would cause the entire derivation to be rebuilt. To support the `freecad.customize` wrapper, we would need a patch similar to the one in #347776, to add command line arguments for specifying additional system macro paths.

For reference, here is a brief discussion with @ein-shved  who added the existing `freecad.customize` functionality: https://github.com/NixOS/nixpkgs/pull/347776#issuecomment-2525086493

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11.20241130.62c435d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/ljk3wvwqqzbmz0pys49ii18qmsi5aibc-source`

## Notify maintainers

@gebner 
@srounce
@ein-shved 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/362835
