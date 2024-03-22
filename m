From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix module options should no longer be lazily evaluated alongside a user's configuration.
Date: Fri, 22 Mar 2024 18:39:09 +0000
Message-ID: <297749.c2015697342@nixpkgs.nixlore.dev>
In-Reply-To: <297749@nixpkgs.nixlore.dev>
References: <297749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297749#issuecomment-2015697342
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 For the noise level of the stack trace, most of the stack trace comes from Nix, with a few annotations from NixOS.
The important things to look at when looking at NixOS stack traces are: `while evaluating the option`. In the pasted stack trace this would have highlighted that the problem was during the evaluation of `home.activation.nix-mod-manager-deploy.data`. I guess Nix could provide a mode where `--show-trace` can have multiple levels of verbosity, one highlighting user-defined context only, and one with all provided context. (cc @thufschmitt )

Then having `while evaluating definitions from '<unknown-file>'` suggests that the module is most likely embedded directly as argument of the `evalModules` function, otherwise it would have a synthetic name. This can probably be refined into `<evalModules.modules>.n`. (cc @roberth )

In this particular case the problem is that the module is not a file path, but it is imported in the flake as `nixosModules.default = {config, ...}: import ./. {inherit pkgs home-manager config;};`, which prevents the modules importer from naming the input. The problem is giving `home-manager` as an input, which can be achieved using the `_module.specialArgs` or as an option:
```
  nixosModules.default = {
    _file = "nix-mod-manager/flake.nix#nixosModules.default";
    imports = [ ./. ]; # Use home-manager attribute in the argument of the module.
    config._module.specialArgs.home-manager = home-manager;
  };
```
```
  nixosModules.default = {
    _file = "nix-mod-manager/flake.nix#nixosModules.default";
    imports = [ ./. ]; # Define the home-manager option.
    config.program.nix-mod-manager.home-manager = home-manager;
  };
```
Also the flake could [have additional tests](https://nix.dev/tutorials/nixos/integration-testing-using-virtual-machines.html) making use of the new module. One way to add determinism in NixOS modules is to add `_module.check = true;`, however, this is not recommended for all configurations as this can cause even weirder failures where options for unused services would be tested while not being consistent with the `enable` flag. So this might be fine for individual tests but DO NOT add this to a module which is supposed to be used by others.
