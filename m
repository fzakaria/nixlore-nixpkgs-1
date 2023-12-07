From: "dechnik" <dechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: maubot (assertion error)
Date: Thu, 07 Dec 2023 08:43:19 +0000
Message-ID: <272627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272627
X-GitHub-Login: dechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. enable maubot with sqlite db in nixos config

### Build log

```
building the system configuration...
error:
       … while calling the 'head' builtin

         at /nix/store/7adgvk5zdfq4pwrhsm3n9lzypb12gw0g-source/lib/attrsets.nix:864:11:

          863|         || pred here (elemAt values 1) (head values) then
          864|           head values
             |           ^
          865|         else

       … while evaluating the attribute 'value'

         at /nix/store/7adgvk5zdfq4pwrhsm3n9lzypb12gw0g-source/lib/modules.nix:807:9:

          806|     in warnDeprecation opt //
          807|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          808|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error:
       Failed assertions:
       - Putting database passwords in your Nix config makes them world-readable. To securely put passwords
       in your Maubot config, change /var/lib/maubot/config.yaml after running Maubot at least once as
       described in the NixOS manual.
```

### Additional context

my config:
```
  services.maubot = {
    enable = true;
    extraConfigFile = config.sops.secrets.maubot-config.path;
    dataDir = "/var/lib/maubot";
    settings = {
      server.port = 29316;
      server.hostname = "127.0.0.1";
      server.ui_base_path = "/_matrix/maubot";
      database = "sqlite:${config.services.maubot.dataDir}/maubot.db";
      plugin_databases.sqlite = "${config.services.maubot.dataDir}/plugins";
      plugin_databases.postgres = null;
    };
  };
```

### Notify maintainers

@chayleaf

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272627
