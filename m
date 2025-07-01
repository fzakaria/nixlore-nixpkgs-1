From: "nenikitov" <nenikitov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Suggestion: A utility function to modify modules during evaluation
Date: Tue, 01 Jul 2025 19:40:25 +0000
Message-ID: <421597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421597
X-GitHub-Login: nenikitov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the problem**

While writing system configurations in `nixosConfigurations`, we have access to `specialArgs` to inject arguments into modules. This can be used to pass down utility functions. It would be useful to have the same ability for generic modules (for `nixosModules` and `homeManagerModules` outputs).

**Proposed solution**

While looking if this already exists, I stumbled onto [this post](https://discourse.nixos.org/t/nixos-module-decorators/34920) which proposes functions to modify module arguments and results. While for my use case I only need to add arguments, I hacked together this implementation:

```nix
{
  outputs.nixosModules = let
    # Utility function
    overlayModule = {
      overlayArgs ? lib.id,
      overlayResults ? lib.id,
    }: mod: args: {
      imports = lib.pipe mod [
        (m: lib.modules.collectModules "" [mod] (overlayArgs args))
        (map (m:
          lib.pipe m [
            (lib.filterAttrs (k: v: lib.elem k ["options" "config"]))
            overlayResults
            (lib.modules.setDefaultModuleLocation m._file)
          ]))
      ];
    };
    myLib = {someConstant = 10;};
  in {
    # Usage
    default =
      overlayModule {
        overlayArgs = args: args // {inherit myLib;};
      }
      ./modules;
  };
}
```

There is probably a better way to implement it that covers more edge cases. Plus, it could be useful to have module path as an argument to `overlayArgs` and `overlayResults`.


**Relevant links**
- [Forum post looking for a similar feature](https://discourse.nixos.org/t/nixos-module-decorators/34920)
- [Forum post about `importApply` and an example of using `specialArgs` to pass a custom library](https://discourse.nixos.org/t/possible-best-practice-for-using-lib-extend-for-custom-config-functions/62345)

**I assert that this issue is relevant for Nixpkgs**

- [x] I assert that this request is not already implemented in the latest [NixOS](https://nixos.org/manual/nixos/unstable/) or [Nixpkgs](https://nixos.org/manual/nixpkgs/unstable/) manuals.*
- [x] I assert that this is not a [duplicate of an existing documentation issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22).*
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.*

---
GitHub: https://github.com/NixOS/nixpkgs/issues/421597
