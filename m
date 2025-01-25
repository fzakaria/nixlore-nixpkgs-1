From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/programs.nix-required-mounts: cuda/opengl outdated patterns
Date: Sat, 25 Jan 2025 13:18:17 +0000
Message-ID: <376699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376699
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

`programs.nix-required-mounts.allowedPatterns."nvidia-gpu"` mounts the symlink `/run/opengl-driver` but not its target (a store path)

I reckon (C++) Nix maybe changed the way it treats symlinks in extra-sandbox-paths?

### Steps to reproduce

https://github.com/NixOS/nixpkgs/pull/375418#issuecomment-2605944905

### Expected behaviour

https://github.com/NixOS/nixpkgs/pull/375418#issuecomment-2613963225

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

The ad hoc fix is to copy-paste the buildEnv definition from `graphics.nix`:

```nix
    programs.nix-required-mounts.allowedPatterns."nvidia-gpu" = {                                                                                                                                                    
      paths = [                                                                                                                                                                                                      
        (pkgs.buildEnv {                                                                                                                                                                                             
          name = "graphics-drivers";                                                                                                                                                                                 
          paths = [ config.hardware.graphics.package ] ++ config.hardware.graphics.extraPackages;                                                                                                                    
        })                                                                                                                                                                                                           
      ];                                                                                                                                                                                                             
    };
```

I'll get around to fixing the nixos module... sometime next week

### System metadata

```
❯ nix-shell -p nix-info --run "nix-info -m"
warning: ignoring the client-specified setting 'netrc-file', because it is a restricted setting and you are not a trusted user
warning: ignoring the client-specified setting 'trusted-public-keys', because it is a restricted setting and you are not a trusted user
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.53, NixOS, 24.11 (Vicuna), 24.11.20241029.807e915`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(ss): `"nixgl"`
 - channels(root): `"nixgl, nixos-21.05.2132.733682c3292"`
 - nixpkgs: `/nix/store/m68ikm8045fj7ys7qvgr608z9l70hh1k-source`
```

### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)
@pbsds 

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/376699
