From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/unbound: settings attrset has too strict type
Date: Sun, 09 Feb 2025 21:52:58 +0000
Message-ID: <380734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380734
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

I wanted to add a response policy zone to unbound. That can be configured with an `rpz` option inside of the `server` block, with multiple sub-options there. That fails with:
`error: A definition for option `services.unbound.settings.server.rpz' is not of type `signed integer or string or boolean or floating point number or list of (signed integer or string or boolean or floating point number)'.`

### Steps to reproduce

A minimal breaking example would be the following snippet:
```nix
  services.unbound = {
    enable = true;
    settings = {
      server = {
        module-config = "\"respip iterator\"";
        rpz = {
          name = "rpz.delegacy.monostack.org";
          url = "https://codeberg.org/Mynacol/delegacy-rpz/raw/branch/experimental/rpz.delegacy.monostack.org.zone";
        };
      };
    };
  };
```

The equivalent snippet as finished unbound config is working fine:
```
server:
  rpz:
    name: rpz.delegacy.monostack.org
    url: https://codeberg.org/Mynacol/delegacy-rpz/raw/branch/experimental/rpz.delegacy.monostack.org.zone
    rpz-log: yes
```

Including the former snippet fails with a type error, but the equivalent resulting unbound.conf works flawlessly. The type definition is too strict, allowing no attribute set below the `server` attrset.

### Expected behaviour

Support all possible config options in unbound.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

The official unbound.conf documentation is here: https://unbound.docs.nlnetlabs.nl/en/latest/manpages/unbound.conf.html#response-policy-zone-options

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.73-hardened1, NixOS, 24.11 (Vicuna), 24.11.20250206.f5a32fa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: [redacted]
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/af01sq1rbshb0prpd7jf35l0a7dcvgzi-lix-2.91.1/share`
 - channels(root): `""`
 - nixpkgs: `/nix/store/5bni29qxcvbqygs8asgzd7gf5vvrs6ay-source`

### Notify maintainers

@a-kenji @SuperSandro2000 @nbdd0121
---

(please ping more relevant maintainers if needed)

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380734
