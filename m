From: "chapoline0" <chapoline0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Looking at `options.hardware.nvidia.datacenter.settings.default.DATABASE_PATH` when `hardware.nvidia.datacenter.enable` is false crashes, even in a `tryEval`
Date: Sun, 04 Feb 2024 09:01:46 +0000
Message-ID: <286240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286240
X-GitHub-Login: chapoline0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If `hardware.nvidia.datacenter.enable` is set to false in a config, then when importing this config to `nix repl`, and trying to read  `nixosConfiguration.default.options.hardware.nvidia.datacenter.settings.default.DATABASE_PATH`, I get an error. The error is not caught by `builtins.tryEval`. If wrapping the `tryEval` in another one, both crash.

### Steps To Reproduce
1. Create a minimal flake configuration with any defined options (except for `hardware.nvidia.datacenter.enable`)
2. `nix repl`
3. `:lf .`
4. `builtins.tryEval nixosConfiguration.default.options.hardware.nvidia.datacenter.settings.default.DATABASE_PATH`

### Expected behavior
`builtins.tryEval` should return that the evaluation failed.

### Screenshots
```
nix-repl> builtins.tryEval nixosConfiguration.default.options.hardware.nvidia.datacenter.settings.default.DATABASE_PATH
error:
       … while calling the 'tryEval' builtin

         at «string»:1:1:

            1| builtins.tryEval nixosConfiguration.default.options.hardware.nvidia.datacenter.settings.default.DATABASE_PATH
             | ^

       … while evaluating the attribute 'default.options.hardware.nvidia.datacenter.settings.default.DATABASE_PATH'

         at /nix/store/mcm21fbi7i6m3f189pkm7zcdn4c9xl40-source/nixos/modules/hardware/video/nvidia.nix:51:11:

           50|           TOPOLOGY_FILE_PATH="${nvidia_x11.fabricmanager}/share/nvidia-fabricmanager/nvidia/nvswitch";
           51|           DATABASE_PATH="${nvidia_x11.fabricmanager}/share/nvidia-fabricmanager/nvidia/nvswitch";
             |           ^
           52|         };

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: value is null while a set was expected
```

### Additional context
Add any other context about the problem here.

### Notify maintainers

@edwtjo 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286240
