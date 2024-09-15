From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: jadx -- kotlin-dsl 4.5.0 missing from deps.json
Date: Sun, 15 Sep 2024 22:31:49 +0000
Message-ID: <342162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342162
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *jadx*

### Build log

```
[...]
jadx> FAILURE: Build failed with an exception.
jadx> * Where:
jadx> Build file '/build/source/buildSrc/build.gradle.kts' line: 1
jadx> * What went wrong:
jadx> Plugin [id: 'org.gradle.kotlin.kotlin-dsl', version: '4.5.0'] was not found in any of the following sources:
jadx> - Gradle Core Plugins (plugin is not in 'org.gradle' namespace)
jadx> - Included Builds (No included builds contain this plugin)
jadx> - Plugin Repositories (could not resolve plugin artifact 'org.gradle.kotlin.kotlin-dsl:org.gradle.kotlin.kotlin-dsl.gradle.plugin:4.5.0')
jadx>   Searched in the following repositories:
jadx>     Gradle Central Plugin Repository
[...]
```

### Additional context

Bisected to commit 4ca88b66fe35da07f74720e786ab434a3ca38fef (gradle: 8.8 -> 8.10). The deps.json includes mention of kotlin-dsl 4.3.1, so I guess maybe changes to dependency resolution in gradle 8.10 led to a different version getting picked. I guess the deps.json might just have to be updated, but I'm not really familiar with the gradle ecosystem...

### Notify maintainers

@emilytrau

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
% nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.50, NixOS, 24.11 (Vicuna), 24.11.git.1355a0cbfeacM`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.0
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/firefly/local/config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/firefly/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/firefly/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/firefly/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/jqp9qx78lafk4hzdf43bxpdv8wkgp0g7-lix-2.91.0/share`
 - nixpkgs: `/etc/nixos/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342162
