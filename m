From: "bclindner" <bclindner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: decent-sampler: cannot launch in REAPER due to missing library libnghttp2
Date: Sun, 15 Jun 2025 00:00:59 +0000
Message-ID: <416829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416829
X-GitHub-Login: bclindner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Related to #349256, but for REAPER. When attempting to load Decent Sampler in this program as a VST3, the plugin fails to load, citing the following error in console logs:

`swell: dlopen() failed: libnghttp2.so.14: cannot open shared object file: No such file or directory`

Seems like this library isn't accessible from REAPER's runtime environment.

### Steps to reproduce

* Launch REAPER via terminal (for logging).
* Set up VST paths in the program to pull from the system VST directories and re-scan (so that the plugin will show in the DAW).
* In the top menu, go to `Track` > `Insert virtual instrument on new track...`
* Select "VST3i: DecentSampler (Decidedly)" from the menu.
Resulting window and console output should match supplied screenshots.

### Expected behaviour

DecentSampler should be visible from the REAPER FX window.

### Screenshots

![Image](https://github.com/user-attachments/assets/0ef1a1b6-ce82-41c9-9f0d-9c8778f43d5f)

![Image](https://github.com/user-attachments/assets/2043e2db-3142-4088-a108-ff2a2124392f)

### Relevant log output

```console
swell: dlopen() failed: libnghttp2.so.14: cannot open shared object file: No such file or directory
```

### Additional context

May be helpful to note this also seems to exist on even more plugin hosts. I tested Ardour and Carla, both were unable to load due to missing shared libraries. The fix in #349256 ended up being adding libnghttp2 to Bitwig Studio's buildInputs, which fixes the problem there.

Wondering if maybe there's a way to reasonably fix this at the package level, i.e. statically link libnghttp2 when building (probably not; this is closed source software AFAIK), to avoid having to add this library to all VST host software to allow it to load decent-sampler.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.05 (Warbler), 25.05.20250612.fd48718`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-23.11, nixos-hardware"`
 - nixpkgs: `/nix/store/mdcn81lf3rqdqg54834irvxmqvvwjrns-source`

### Notify maintainers

@adam248 @chewblacka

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
GitHub: https://github.com/NixOS/nixpkgs/issues/416829
