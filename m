From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libbluray fails to build with `withJava = true`
Date: Sun, 17 Mar 2024 20:25:53 +0000
Message-ID: <296748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296748
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

```
nix build --impure --expr '(builtins.getFlake "github:nixos/nixpkgs/f471be9644f3ab2f3cb868de1787ab70a537b0e7").legacyPackages.${builtins.currentSystem}.libbluray.override { withJava = true; }'
```

### Build log

https://gist.github.com/anna328p/5c87b29c3092ea1ae811d808ecafd06f

Relevant:
```
compile:
    [javac] /build/libbluray-1.3.4/src/libbluray/bdj/build.xml:26: warning: 'includeantruntime' was not set, defaulting to build.sysclasspath=last; set to false for repeatable builds
    [javac] Compiling 33 source files to /build/libbluray-1.3.4/src/libbluray/bdj/build
    [javac] warning: [options] bootstrap class path not set in conjunction with -source 5
    [javac] error: Source option 5 is no longer supported. Use 8 or later.
    [javac] error: Target option 5 is no longer supported. Use 8 or later.
```

### Additional context

Started happening fairly recently. Haven't bisected.

Probably linked to a JDK version upgrade.

### Notify maintainers

@abbradar 

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.7, NixOS, 24.05 (Uakari), 24.05.20231216.7d69298`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.2`
 - nixpkgs: `/nix/store/1ydlmmcygpzhmknqgnslwnzmwdg2fwhk-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296748
