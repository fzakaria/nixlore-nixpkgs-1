From: "Herschenglime" <Herschenglime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vcv-rack 2.6.0: Fails to launch with segfault
Date: Tue, 25 Mar 2025 15:36:09 +0000
Message-ID: <393113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393113
X-GitHub-Login: Herschenglime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When trying to launch vcv rack version 2.6.0 from the command line with `Rack`, the program fails to launch with the following error:

```shell
MESA-INTEL: warning: ../src/intel/vulkan/anv_formats.c:802: FINISHME: support YUV colorspace with DRM format modifiers
MESA-INTEL: warning: ../src/intel/vulkan/anv_formats.c:834: FINISHME: support more multi-planar formats with DRM modifiers
fish: Job 1, 'Rack' terminated by signal SIGSEGV (Address boundary error)
```

Before this, it pops up a window saying it crashed due to a buggy patch and if you'd like to try reopening it or starting with a blank one. No matter which option you choose, this still happens.

As far as I know its trying to open the default patch, but obviously I can't be sure because it doesn't ever make it into the UI. 

### Steps to reproduce

Launch VCV rack from the desktop file or the command line.

Observe that it fails to start.

### Expected behaviour

VCV rack launches properly and enters the gui

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I'm not sure if 2.6.0 has ever worked for me, but I rolled back to version 2.5.1 with an overlay in my NixOS config and that launches succesfully, making me think its an issue with the new version.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.19, NixOS, 25.05 (Warbler), 25.05.20250315.c80f6a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/etc/nix/path/nixpkgs`

### Notify maintainers

@nathyong
@jpotier
@ddelabru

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
GitHub: https://github.com/NixOS/nixpkgs/issues/393113
