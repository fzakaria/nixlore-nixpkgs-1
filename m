From: "jlamur" <jlamur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: GC race condition with --build-host
Date: Sat, 14 Dec 2024 18:01:49 +0000
Message-ID: <365225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365225
X-GitHub-Login: jlamur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

There are two warnings when building with `--build-host`: `warning: you did not specify '--add-root'; the result might be removed by the garbage collector`.
The first time it is because you evaluate the config on the local host, then the second time on the build host when you realize.

The underlying problem is a race condition: the GC could delete the drv and the realization before you copy/activate them.

This problem exists in the legacy nixos-rebuild.

Relevant trace:
```
$ nixos-rebuild-ng -f default.nix -A bob switch --target-host bob --build-host bob -v
[...]
building the system configuration...
debug: nixos_rebuild.process: calling run with args=['nix-instantiate', PosixPath('default.nix'), '--attr', 'bob.config.system.build.toplevel', '-v'], kwargs={'stdout': -1}, extra_env=None
[...]
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
[...]
debug: nixos_rebuild.process: calling run with args=['ssh', '-o', 'ControlMaster=auto', '-o', 'ControlPath=/tmp/nixos-rebuild.ehxn453f/ssh-%n', '-o', 'ControlPersist=60', 'bob', '--', 'nix-store', '--realise', '/nix/store/1g3pbhalxk7gsg99jsj4kzjg0kpsyv7d-nixos-system-bob-24.11pre-git.drv', '-v'], kwargs={'stdout': -1}, extra_env=None
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
[...]
```

## Notify maintainers

@thiagokokada

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365225
