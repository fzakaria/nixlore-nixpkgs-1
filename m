From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vkquake
Date: Wed, 23 Oct 2024 22:33:29 +0000
Message-ID: <350804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350804
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

1. Attempt to build vkquake

### Build log

```
> FAILED: indirect_clear.comp.c
> /nix/store/gfwz9xkxw1ingpbb69imbhvmbgsfpisw-glslang-14.3.0-bin/bin/glslangValidator -V -o indirect_clear.comp.spv ../Shaders/indirect_clear.comp --depfile indirect_clear.comp.deps && /nix/store/gfwz9xkxw1ingpbb69imbhvmbgsfpisw-glslang-14.3.0-bin/bin/spirv-opt -Os indirect_clear.comp.spv -o indirect_clear.comp.spv && /nix/store/gfwz9xkxw1ingpbb69imbhvmbgsfpisw-glslang-14.3.0-bin/bin/spirv-remap -s -o . -i indirect_clear.comp.spv && /build/source/build/bintoc indirect_clear.comp.spv indirect_clear.comp_spv indirect_clear.comp.c
> ../Shaders/indirect_clear.comp
> free(): double free detected in tcache 2
> Aborted (core dumped)
> [15/149] Generating Shaders_alias_frag with a custom command
> FAILED: alias.frag.c
> /nix/store/gfwz9xkxw1ingpbb69imbhvmbgsfpisw-glslang-14.3.0-bin/bin/glslangValidator -V -o alias.frag.spv ../Shaders/alias.frag --depfile alias.frag.deps && /nix/store/gfwz9xkxw1ingpbb69imbhvmbgsfpisw-glslang-14.3.0-bin/bin/spirv-opt -Os alias.frag.spv -o alias.frag.spv && /nix/store/gfwz9xkxw1ingpbb69imbhvmbgsfpisw-glslang-14.3.0-bin/bin/spirv-remap -s -o . -i alias.frag.spv && /build/source/build/bintoc alias.frag.spv alias.frag_spv alias.frag.c
> ../Shaders/alias.frag
> free(): double free detected in tcache 2
> Aborted (core dumped)
> [16/149] Generating Shaders_indirect_comp with a custom command
> FAILED: indirect.comp.c
> /nix/store/gfwz9xkxw1ingpbb69imbhvmbgsfpisw-glslang-14.3.0-bin/bin/glslangValidator -V -o indirect.comp.spv ../Shaders/indirect.comp --depfile indirect.comp.deps && /nix/store/gfwz9xkxw1ingpbb69imbhvmbgsfpisw-glslang-14.3.0-bin/bin/spirv-opt -Os indirect.comp.spv -o indirect.comp.spv && /nix/store/gfwz9xkxw1ingpbb69imbhvmbgsfpisw-glslang-14.3.0-bin/bin/spirv-remap -s -o . -i indirect.comp.spv && /build/source/build/bintoc indirect.comp.spv indirect.comp_spv indirect.comp.c
> ../Shaders/indirect.comp
> free(): double free detected in tcache 2
> Aborted (core dumped)
> [17/149] Generating Shaders_alias_alphatest_frag with a custom command
> FAILED: alias_alphatest.frag.c
> /nix/store/gfwz9xkxw1ingpbb69imbhvmbgsfpisw-glslang-14.3.0-bin/bin/glslangValidator -V -o alias_alphatest.frag.spv ../Shaders/alias_alphatest.frag --depfile alias_alphatest.frag.deps && /nix/store/gfwz9xkxw1ingpbb69imbhvmbgsfpisw-glslang-14.3.0-bin/bin/spirv-opt -Os alias_alphatest.frag.spv -o alias_alphatest.frag.spv && /nix/store/gfwz9xkxw1ingpbb69imbhvmbgsfpisw-glslang-14.3.0-bin/bin/spirv-remap -s -o . -i alias_alphatest.frag.spv && /build/source/build/bintoc alias_alphatest.frag.spv alias_alphatest.frag_spv alias_alphatest.frag.c
> ../Shaders/alias_alphatest.frag
> free(): double free detected in tcache 2
> Aborted (core dumped)
> [18/149] Precompiling header ../Quake/quakedef.h
> ninja: build stopped: subcommand failed.
For full logs, run 'nix log /nix/store/95a8jr7q7s9j1zhcs6igdj4bk11w8jv9-vkquake-1.31.2.drv'.
```

### Additional context

This build failure was introduced by commit c3948c21ef00fbf8ef02f3c2922e84ba72e8a62b

### Notify maintainers

@bobby3605

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.2, NixOS, 24.11 (Vicuna), 24.11.20241006.c31898a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/cassidy/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/cassidy/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/cassidy/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/cassidy/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/cfl6rqw64ndbh2m0qapg410jf4xmycia-lix-2.91.0/share`
 - nixpkgs: `/nix/store/rs4fjbnw4qx7ns2hzzrz2iz52va7vs5z-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350804
