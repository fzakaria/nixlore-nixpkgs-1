From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opengamepadui: assumes gamescope in PATH
Date: Tue, 01 Apr 2025 21:27:27 +0000
Message-ID: <395304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395304
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The opengamepadui package assumes that gamescope is in the user's path. The path to gamescope's binary should instead be hardcoded (if it is to be included at all).

### Steps to reproduce

```
❯ nix run nixpkgs#opengamepadui
Executing: gamescope -w 1920 -h 1080 -f --xwayland-count 2 -- /nix/store/lghp4pgavcw3rm33j9vyx00hmjdkgdr9-opengamepadui-0.37.0/share/opengamepadui/opengamepad-ui.x86_64 
/nix/store/lghp4pgavcw3rm33j9vyx00hmjdkgdr9-opengamepadui-0.37.0/bin/opengamepadui: line 14: exec: gamescope: not found
```

### Expected behaviour

The derivation would reference the gamescope derivation's gamescope binary

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I'm not convinced launching it though gamescope is correct anyway since the way it's called makes assumptions about the user's hardware and/or preferences; I'm inclined to say that `$out/bin/opengamepadui` should link to `$out/share/opengamepadui/opengamepad-ui.${platform}`. At the very least, an `opengamepadui-unwrapped` package should be provided so that users can provide their own gamescope parameters.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0, NixOS, 25.05 (Warbler), 25.05.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.26.3`
 - nixpkgs: `/nix/store/4m21g6b3bq78vn5skaxjmqwg7fnir87j-source`

### Notify maintainers

@shadowapex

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
GitHub: https://github.com/NixOS/nixpkgs/issues/395304
