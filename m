From: "aleloi" <aleloi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages.nsight_compute: Could not find required target platform directory
Date: Tue, 08 Jul 2025 20:42:07 +0000
Message-ID: <423609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423609
X-GitHub-Login: aleloi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Can't start profiling an application. A warning in `ncu-ui` says that it's looking for `${pkgs.cudaPackages.nsight_compute}/bin/target/linux-desktop-glibc_2_11_3-x86/`, but the only folder that exists is `${pkgs.cudaPackages.nsight_compute}/bin/target/linux-desktop-glibc_2_11_3-x64`.

### Steps to reproduce

* `NIXPKGS_ALLOW_UNFREE=1` nix-shell -p cudaPackages.nsight_compute`
* start `ncu-ui`
* try to profile an application

### Expected behaviour

profiling works

### Screenshots

https://github.com/user-attachments/assets/073e4c48-68d3-45f4-ae3b-f6f4a3a453eb

### Relevant log output
```console

```
### Additional context

Just running `ncu` also seems to have problems. It tries to find the stock sections in the wrong place, and there seems to not be any flag to override it:
```
==WARNING== Could not deploy stock section files to "/home/alex/Documents/NVIDIA Nsight Compute/2025.1.1/Sections".
Set the HOME environment variable to a writable directory.
==WARNING== Using "/nix/store/jy8y8ka4xfhbrci7fcnfvxawbfsjdfqd-nsight_compute-2025.1.1.2/bin/target/linux-desktop-glibc_2_11_3-x64/../../sections" instead.
==WARNING== See https://docs.nvidia.com/nsight-compute/ProfilingGuide/index.html#faq.
==WARNING== Failed to add default section search path /nix/store/jy8y8ka4xfhbrci7fcnfvxawbfsjdfqd-nsight_compute-2025.1.1.2/bin/target/linux-desktop-glibc_2_11_3-x64/../../sections.
==ERROR== Failed to add rules search path /nix/store/jy8y8ka4xfhbrci7fcnfvxawbfsjdfqd-nsight_compute-2025.1.1.2/bin/target/linux-desktop-glibc_2_11_3-x64/../../sections.
```
The sections are one additional step up, in ../../../sections

https://github.com/NixOS/nixpkgs/issues/288059 seems related but different

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.05 (Warbler), 25.05.805252.b43c397f6c21`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/q0b32kq4djk8iz4bs93hkz3ldrnbvfbb-nixos-25.05/nixos`

### Notify maintainers

@ConnorBaker @prusnak @samuela @SomeoneSerge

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
GitHub: https://github.com/NixOS/nixpkgs/issues/423609
