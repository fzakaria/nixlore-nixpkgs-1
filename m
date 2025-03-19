From: "ferrine" <ferrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module Update nixos/zerotierone
Date: Wed, 19 Mar 2025 10:22:06 +0000
Message-ID: <391246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391246
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing module for zerotier one doe not provide granular settings per interface like in https://docs.zerotier.com/config/#configuration-files
```
allowManaged=1
allowGlobal=0
allowDefault=0
allowDNS=0
```
It thus requires one to run
```
zerotier-cli set <network ID> <setting>
```
manually per interface.

Inspecting the module provided by nixos I found it is not suitable for immediate extension since
```
options.services.zerotierone.joinNetworks
```
is a list of string network identifiers.

In order to be concise on network configuration it should rather be a set where attr name is network id and content is network configuration

Here is an example type for the module
```nix
networkConfigItemType = with types; attrsOf (submodule {
    options = {
      allowManaged = mkOption {
        type = enum [ "0" "1" ];
        default = "1";
        example = "1";
        description = "Allow managed configuration for this network.";
      };
      allowGlobal = mkOption {
        type = enum [ "0" "1" ];
        default = "0";
        example = "1";
        description = "Allow global configuration for this network.";
      };
      allowDefault = mkOption {
        type = enum [ "0" "1" ];
        default = "0";
        example = "1";
        description = "Allow default configuration for this network.";
      };
      allowDNS = mkOption {
        type = enum [ "0" "1" ];
        default = "0";
        example = "1";
        description = "Allow DNS configuration for this network.";
      };
    };
  });
  networkConfigType = with types; attrsOf networkConfigItemType;
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/391246
