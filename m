From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/home-assistant: hard to compose `package` with an overriden Python interpreter and `customComponents` options
Date: Thu, 12 Sep 2024 11:42:34 +0000
Message-ID: <341366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341366
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The home-assistant module provides [an option](https://search.nixos.org/options?channel=24.05&show=services.home-assistant.package&from=0&size=50&sort=relevance&type=packages&query=services.home-assistant.package) to override the package used, which is useful e.g. to work around the issue described in #341001 by overriding the Python intepreter used (`services.home-assistant-package = pkgs.homeAssistant.override { python312 = ... }`.

However, overriding the Python that HASS uses this way, in conjunction with `services.home-assistant.customComponents` and the `pkgs.home-assistant-custom-components` set means that HASS itself is built with a different Python than the custom components are built with. In other words, the following configuration:

```nix
{ pkgs, ... }: {
  services.home-assistant = {
    enable = true;
    package = pkgs.home-assistant.override { python312 = pkgs.python312Full; };
    customComponents = with pkgs.home-assistant-custom-components [ ble_monitor ];
  };
} 
```

will fail with an error similar to this:

```
The Python derivation 'python3.12-custom-components/ble_monitor-12.12.1' depends on a Python derivation
named 'python3.12-aioblescan-0.2.14', but the two derivations use different versions
of Python:

    'python3.12-custom-components/ble_monitor-12.12.1' uses /nix/store/kqjp2f4zpqak97sy676san6np99613ff-python3-3.12.4
                        'python3.12-aioblescan-0.2.14' uses /nix/store/2k2x2sryp23v2hk4g4id171aq91kkwzh-python3-3.12.4

```

This is because the [component builder refers to `home-assistant`](https://github.com/NixOS/nixpkgs/blob/bf038bd724982de67a2ee9a6b2f1fcb7d6a87bd7/pkgs/servers/home-assistant/build-custom-component/default.nix#L2), which is the bare, non-customized `pkgs.home-assistant`.

### Workaround

This is how I currently solve this in my configuration:

```nix
{ lib, pkgs, ... }:
let
  home-assistant = pkgs.home-assistant.override {
    python312 = pkgs.python312Full;;
  };
  # Build custom components with the overriden Home Assistant,
  # avoid conflicting Pythons.
  haCallPackage = lib.callPackageWith (pkgs // home-assistant.python.pkgs // {
    buildHomeAssistantComponent = pkgs.buildHomeAssistantComponent.override {
      inherit home-assistant;
    };
    callPackage = haCallPackage;
  });
  custom-components = haCallPackage (import "${pkgs.path}/pkgs/servers/home-assistant/custom-components") { };
in
{
  services.home-assistant = {
    enable = true;
    customComponents = with custom-components; [ some-custom-component ];
    package = home-assistant;
  };
}
```

## Idea for solving this

We could make the `components` option of the HA module have the type `types.functionTo (types.listOf types.package)`. You might know this as the signature of `python.withPackages`. This pattern is also used in NixOS modules, e.g. [octoprint](https://search.nixos.org/options?channel=24.05&show=services.octoprint.plugins&from=0&size=50&sort=relevance&type=packages&query=octoprint.plugins).

The usage of the option would change to this:

```nix
{
  services.home-assistant = {
    enable = true;
    customComponents = hc: [ hc.some-custom-component ];
  };
}
```

The HA module would then call this function with the set of `custom-components` computed roughly as described in my workaround above - having injected `buildHomeAssistantComponent` with the correct `home-assistant` (and thus the correct Python interpreter as well).

This would be a breaking change to the option, unless we can (and want to) support both forms (list of derivation; function to list of derivation).

---

/cc Home Assistant team @fabaff @mweinelt @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341366
