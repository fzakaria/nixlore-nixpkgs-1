From: "dminca" <dminca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: krr
Date: Tue, 16 Jul 2024 11:37:55 +0000
Message-ID: <327629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327629
X-GitHub-Login: dminca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *krr*

### Build log
```
error:
           … while calling the 'derivationStrict' builtin
    
             at /builtin/derivation.nix:9:12: (source not available)
    
           … while evaluating derivation 'home-manager-generation'
             whose name attribute is located at /nix/store/kr5gpvypsqk6h2ahjk7lj40293fyzjbx-source/pkgs/stdenv/generic/make-derivation.nix:334:7
    
           … while evaluating attribute 'buildCommand' of derivation 'home-manager-generation'
    
             at /nix/store/kr5gpvypsqk6h2ahjk7lj40293fyzjbx-source/pkgs/build-support/trivial-builders/default.nix:68:16:
    
               67|         enableParallelBuilding = true;
               68|         inherit buildCommand name;
                 |                ^
               69|         passAsFile = [ "buildCommand" ]
    
           (stack trace truncated; use '--show-trace' to show the full trace)
    
           error: Package ‘python3.12-prometrix-0.1.18-unstable-2024-04-30’ in /nix/store/kr5gpvypsqk6h2ahjk7lj40293fyzjbx-source/pkgs/development/python-modules/prometrix/default.nix:57 is marked as broken, refusing to evaluate.
    
           a) To temporarily allow broken packages, you can use an environment variable
              for a single invocation of the nix tools.
    
                $ export NIXPKGS_ALLOW_BROKEN=1
    
              Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                    then pass `--impure` in order to allow use of environment variables.
    
           b) For `nixos-rebuild` you can set
             { nixpkgs.config.allowBroken = true; }
           in configuration.nix to override this.
    
           c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
             { allowBroken = true; }
           to ~/.config/nixpkgs/config.nix.
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@azahi

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-darwin"`
 - host os: `Darwin 23.5.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327629
