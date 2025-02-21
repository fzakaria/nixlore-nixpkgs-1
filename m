From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mesa.drivers: 24.3.1 version bump introduces huge closure size up (938.9 MiB -> 2.0 GiB)
Date: Fri, 21 Feb 2025 13:29:58 +0000
Message-ID: <383936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383936
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

24.3.1 version bump (commit 09cbcd64756d25b37b31a752ded344ad63db8e8b) introduces huge closure size up (938.9 MiB -> 2.0 GiB), probably due to wrong `mesa.opencl` reference.

Since `hardware.graphics.package` is `mesa.drivers`, system closure size will be 1G up if `hardware.graphics.enable = true`.

### Steps to reproduce

### Version 24.3.1

```
$ git clone https://github.com/NixOS/nixpkgs.git
$ cd nixpkgs
$ git checkout 09cbcd64756d25b37b31a752ded344ad63db8e8b
HEAD is now at 09cbcd64756d mesa: 24.2.8 -> 24.3.1
$ nix build -f . mesa.drivers
$ nix path-info --closure-size --human-readable ./result-drivers
/nix/store/03aq9zij4n2p8f14qg1ic2v8y0qg576n-mesa-24.3.1-drivers    2.0 GiB
$ nix path-info --recursive ./result-drivers | grep opencl
/nix/store/7x3ma8kffspigc5r8xm6j2221lxr0p95-mesa-24.3.1-opencl
```

### Version 24.2.8

```
$ git checkout 09cbcd64756d25b37b31a752ded344ad63db8e8b^
Previous HEAD position was 09cbcd64756d mesa: 24.2.8 -> 24.3.1
HEAD is now at da04282d8f29 Merge master into staging-next
$ nix path-info --closure-size --human-readable ./result-drivers
/nix/store/pfl76gajwhnll42k13s14rj0mcwmxgdc-mesa-24.2.8-drivers  938.9 MiB
$ nix path-info --recursive ./result-drivers | grep opencl
# no opencl
```

Note, 09cbcd64756d25b37b31a752ded344ad63db8e8b is the direct child of da04282d8f29

### Expected behaviour

`mesa.drivers` should not reference `mesa.opencl`.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.14, NixOS, 25.05 (Warbler), 25.05.20250220.dad5644`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/97hxap05brgklr57xh7qaab6s833rfg0-source`

### Notify maintainers

@K900
 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/383936
