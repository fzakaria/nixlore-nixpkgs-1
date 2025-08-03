From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Sun, 03 Aug 2025 15:14:34 +0000
Message-ID: <372170.c3148488362@nixpkgs.nixlore.dev>
In-Reply-To: <372170@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#issuecomment-3148488362
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I love this! Some notes:

Composability brings to mind [infuse.nix](https://codeberg.org/amjoseph/infuse.nix), a library that builds, for example, `.override` calls neatly.

I thought of an API like this, could it work? I guess it has the problem of not being able to configure dependencies but I was thinking of having non-NixOS-managed service depenencies. Maybe DAGs or attrnames would work better?
```nix
{ config, lib, ... }:
# {  _type = "systemd"; perMachineUuid = "..."; ... exports.url = ""; }
serviceInstances.database = modules.postgres {};

# {  _type = "external"; exports.url = "redis://10.0.0.2:1234"; }
serviceInstances.cache = modules.redisExternal { host = "10.0.0.2"; port = 1234; auth = "?"; };

# produces dependency on `database`, automatically doing permissioning and provisioning secrets
serviceInstances.webapp = modules.webapp { inherit (config.serviceInstances) database cache; };


modules.webapp = { database, cache }: let
  # resolve/fix/etc; just look for it in `config`
  database = config.resolveServiceInstanceOrThrow database;
  cache = config.resolveServiceInstanceOrThrow cache;
in {
  env.DATABASE_URL = database.exports.url;
  env.CACHE_URL = cache.exports.url;

  require_units_at_startup = [
    database # resolves to systemd.Requites = [ database.exports.systemd.unitName ];
    cache # resolves to ??? (see below)
  ];
};
```

We really need a contract system here, as specified in the Discourse thread in the issue text. For example, how do you specify dependencies on things that aren't managed by the current NixOS instance? With `systemd` you can do some things like waiting for the network or mounts to be online, but could you somehow dynamically integrate external sources here?

Seeing as modifying global state is disallowed (service instances can't set `environment.systemPackages`), I think this is a natural step forward; adding integration for Kubernetes and similar scheduling systems, while basing the configuration on Nix/NixOS.

> If the process doesn't need to know its user name, user, can just be ignored and omitted.

Could this be expanded to support systemd's `DynamicUser`? I.e. don't create a user.

Also let's use abstractions and FHS as much as we can: e.g. [systemd's `StateDirectory`](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectory=).
