From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: clamav-freshclam.service
Date: Sun, 21 Jan 2024 00:56:47 +0000
Message-ID: <282450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282450
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
in system nixos module, installed via flake nixos-rebuild switch
```nix
  services.clamav.daemon.enable = true;
  services.clamav.updater.enable = true;
  services.clamav.updater.interval = "weekly";
```
on nixpkgs version
```nix
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
```
```
• Updated input 'nixpkgs':
    'github:nixos/nixpkgs/842d9d80cfd4560648c785f8a4e6f3b096790e19' (2024-01-17)
  → 'github:nixos/nixpkgs/bbe7d8f876fbbe7c959c90ba2ae2852220573261' (2024-01-19)

```

### Build log

```
evaluating derivation 'git+file:///home/birdee/Projects/birdeeSystems#nevaluating derivation 'git+file:///home/birdee/Projects/birdeeSystems#nixosConfigurationerror:
       … while calling anonymous lambda

         at /nix/store/kwd6lmx004rkv2r00vj3fcg5ijfvnagk-source/lib/attrsets.nix:956:24:

          955|     let f = attrPath:
          956|       zipAttrsWith (n: values:
             |                        ^
          957|         let here = attrPath ++ [n]; in

       … while calling 'g'

...etc...

      … while evaluating the option `system.build.toplevel':

       … while calling anonymous lambda

         at /nix/store/kwd6lmx004rkv2r00vj3fcg5ijfvnagk-source/lib/modules.nix:824:28:

          823|         # Process mkMerge and mkIf properties.
          824|         defs' = concatMap (m:
             |                            ^
          825|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/nix/store/kwd6lmx004rkv2r00vj3fcg5ijfvnagk-source/nixos/modules/system/activation/top-level.nix':

       … from call site

         at /nix/store/kwd6lmx004rkv2r00vj3fcg5ijfvnagk-source/lib/modules.nix:825:137:

          824|         defs' = concatMap (m:
          825|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          826|         ) defs;

       … while calling 'dischargeProperties'

         at /nix/store/kwd6lmx004rkv2r00vj3fcg5ijfvnagk-source/lib/modules.nix:896:25:

          895|   */
          896|   dischargeProperties = def:
             |                         ^
          897|     if def._type or "" == "merge" then

       … from call site

         at /nix/store/kwd6lmx004rkv2r00vj3fcg5ijfvnagk-source/nixos/modules/system/activation/top-level.nix:71:12:
                    70|   # Replace runtime dependencies
           71|   system = foldr ({ oldDependency, newDependency }: drv:
             |            ^
           72|       pkgs.replaceDependency { inherit oldDependency newDependency drv; }

       … while calling 'foldr'

...etc...

       error:
       Failed assertions:
       - clamav-freshclam.service is ordered after 'network-online.target' but doesn't depend on it
```

### Additional context
I excerpted the interesting portions of the stack trace for you above.

Basically, I flake updated and clamav enabled via the 3 lines at the top failed to build.

### Notify maintainers

@robberer @qknight  @globin 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.73, NixOS, 24.05 (Uakari), 24.05.20240119.bbe7d8f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282450
