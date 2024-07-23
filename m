From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pkgs.formats.hocon` emits `include` statements without a new-line
Date: Tue, 23 Jul 2024 16:27:56 +0000
Message-ID: <329448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329448
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When combining `_include` with normal attributes (which is valid in hocon), then the resulting hocon file is not parseable by scala's hocon parser.

### Steps To Reproduce

```console
Welcome to Nix 2.18.2. Type :? for help.

nix-repl> :lf nixpkgs/nixos-unstable
Added 15 variables.

nix-repl> hocon = legacyPackages.x86_64-linux.formats.hocon { }

nix-repl> :b hocon.generate "test" { _includes = [(hocon.lib.mkInclude "my_include")]; other_attr = 13; }

This derivation produced the following outputs:
  out -> /nix/store/nv0brxny5qk9wjd5z6781hx8fj4g6r36-test
```

where `/nix/store/nv0brxny5qk9wjd5z6781hx8fj4g6r36-test` looks like this:

```hocon
{
  include "my_include""other_attr" = 13
}
```

### Expected behavior

```hocon
{
  include "my_include"
  "other_attr" = 13
}
```

### Additional context
I'm trying to extend [this](https://github.com/Systems-Modeling/SysML-v2-API-Services/blob/master/conf/application.conf) config file with custom values coming from a module, by generating something akin this:

```
include "application.conf"
play.http.server.port=80
```

### Notify maintainers

@h7x4 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.31, NixOS, 24.05 (Uakari), 24.05.20240524.d12251e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `""`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/329448
