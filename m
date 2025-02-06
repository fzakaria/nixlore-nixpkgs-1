From: "Spatenheinz" <Spatenheinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-build fails with `infinite recursion` on _module.args used as conditional in submodule.
Date: Thu, 06 Feb 2025 15:57:18 +0000
Message-ID: <379855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379855
X-GitHub-Login: Spatenheinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


If i define a nixos configuration like:

```
# configuration.nix
{ config, lib, pkgs, ... }:

{
  _module.args = {
    test = "1";
  };

  imports = [
    ./mod.nix
  ];
}
# mod.nix
{ config, lib, pkgs, test, ... }:

if test == "1" then
{

  environment.variables = {
    "ENV_NOT_WORKING" = test;
  };

} else {}
```

What this example showcases is the usage of an argument defined in `_module.args` in a conditional. This gives an error of infinite recursion encounted. Can be run  via `nixos-rebuild build-vm -I nixos-config=./configuration.nix`. 

I am unsure if it is not allowed to use if-then-else like this, but AFAICT it should be an expression like any other that evaluates to an attribute set. so it should be a valid module definition.

To me it is especially weird that it fails with an infinite recursion error. But It must be related to how _modules.args are handled.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/379855
