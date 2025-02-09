From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nix-required-mounts: module overrides system features
Date: Sun, 09 Feb 2025 11:14:18 +0000
Message-ID: <380601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380601
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

After enabling this module my system is not able to build the derivations that require `big-parallel` system feature.



### Steps to reproduce

```nix
{
  programs.nix-required-mounts.enable = true;
  programs.nix-required-mounts.presets.nvidia-gpu.enable = true;
}
```

Now my desktop system (ymir) doesn't have the default system features of nixos (here is me comparing to my laptop configuration (tartarus)):
```
$ nix eval .#nixosConfigurations.ymir.config.nix.settings.system-features
trace: Obsolete option `hardware.opengl.extraPackages' is used. It was renamed to `hardware.graphics.extraPackages'.
trace: Obsolete option `hardware.opengl.package' is used. It was renamed to `hardware.graphics.package'.
[ "gpu" "nvidia-gpu" "opengl" "cuda" ]

$ nix eval .#nixosConfigurations.tartarus.config.nix.settings.system-features
[ "nixos-test" "benchmark" "big-parallel" "kvm" ]
```

Side Note: these trace of these warnings will leave once the #372861 passes through to nixos-unstable. So i think it is unrelated.




### Expected behaviour

I think the expected system-features list woud be [ "nixos-test" "benchmark" "big-parallel" "kvm" "gpu" "nvidia-gpu" "opengl" "cuda" ]

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I think this issue is related to the potential solution: https://github.com/NixOS/nixpkgs/issues/379764
And i think this is also another nice addition to the system-features logic https://github.com/NixOS/nixpkgs/pull/372878

I am still learning about this part of the nixos. So i am not confident or knowledgable enough to make useful comments. I am trying some solutions on my nixpkgs fork if i can muster up a working solution i will open a PR to close this issue.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.12, NixOS, 25.05 (Warbler), 25.05.20250208.a79cfe0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/j33wzkzndh41cyyy7i18bqm1srlv84cq-source`


### Notify maintainers


cc: @SomeoneSerge (thank you so much for your contributions, lately everything that i wanted to accomplish with nixos kept leading me to your efforts) 


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380601
