From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authelia: 4.37.5 -> 4.38.9
Date: Thu, 04 Apr 2024 21:17:19 +0000
Message-ID: <299309.c2038240493@nixpkgs.nixlore.dev>
In-Reply-To: <299309@nixpkgs.nixlore.dev>
References: <299309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299309#issuecomment-2038240493
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gave a try at updating the module (I do not have much experience on that), and have currently the following to still have the host+port settings working but transformed into the address (for backwards compatibility):
```nix
# In autheliaOpts, remove server.host & server.port and add server.address

imports =
    # settings.server.address should be set instead of host + port
    (map
      (name:
        let
          serverConfigPath = [ "services" "authelia" "instances" name "settings" "server" ];
          hostConfigPath = serverConfigPath ++ [ "host" ];
          portConfigPath = serverConfigPath ++ [ "port" ];
          addressConfigPath = serverConfigPath ++ [ "address" ];
        in
        lib.mkMergedOptionModule
          [
            hostConfigPath
            portConfigPath
          ]
          addressConfigPath
          (config:
            let
              host = lib.attrByPath hostConfigPath "" config;
              port = lib.attrByPath portConfigPath 9091 config;
            in
            "tcp://${host}:${port}/"
          )
      )
      (lib.attrNames cfg.instances));
```
However, this has two problems:
- nix encounters an infinite recursion at the `map (...) (lib.attrNames cfg.instances)`
- And if I test with a single instance name, I get the following error:
  ```
  The option `services.authelia.instances' in module `<...>/security/authelia.nix' would be a parent of the following options, but its type `attribute set of (submodule)' does not support nested options.
        - option(s) with prefix `services.authelia.instances.main' in module `<...>/security/authelia.nix'
  ```
  Which I assume is due to `mkMergedOptionModule` trying to define the old options but clashes with the usage of `type = types.submodule { ... }` which defines a specific attribute set

If someone has any idea on how to fix this or a better way of doing things, feel free to share your thoughts.
