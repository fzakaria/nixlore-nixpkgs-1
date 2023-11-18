From: "HonbraDev" <HonbraDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot use UNIX socket for http listener in services.matrix-synapse
Date: Sat, 18 Nov 2023 04:06:19 +0000
Message-ID: <268225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268225
X-GitHub-Login: HonbraDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Synapse 1.89.0 introduced support for listeners to be UNIX sockets. The configuration key `path` is used for that ([docs](https://matrix-org.github.io/synapse/latest/usage/configuration/config_documentation.html#listeners)). However, this cannot be specified, since the service explicitly defines a `listenerType`, which isn't freeform.

### Steps To Reproduce

```nix
services.matrix-synapse.settings.listeners = [{
  path = "/run/matrix-synapse.sock";
}];
```

### Expected behavior

You should be able to use the key `path` in the definition of a listener.

### Notify maintainers

@Ma27 @fadenb @mguentner @Ralith @dali99 @sumnerevans @NickCao

### Metadata

```console
[honbra@refcell:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.62, NixOS, 23.11 (Tapir), 23.11.20231112.e44462d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268225
