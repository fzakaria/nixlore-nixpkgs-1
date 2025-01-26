From: "StillerHarpo" <StillerHarpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unl0kr: too many attempts to activate: giving up on steam deck
Date: Sun, 26 Jan 2025 15:23:12 +0000
Message-ID: <377004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377004
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

After upgrading my steam deck to the newest `nixpkgs-unstable` `unl0kr` won't unlock my deck. It givies up and goes into emergency mode.

After downgrading unlokr (https://gitlab.com/StillerHarpo/nixosconfiguration/-/commit/38bb3c484d9b3d579b783a49fcc65b376568bf7d) it works again.



### Steps to reproduce

* install jovian nixos on a steam deck
* add 
 ```
   boot = {
    initrd = {
      availableKernelModules = ["evdev" "hid-generic" "i2c_hid_api" "hid_multitouch"];
      unl0kr.enable = true;
   };
};
```
* Try to unlock the steam deck


### Expected behaviour

unlocks the deck

### Screenshots

_No response_

### Relevant log output

```console
Suspious parts in the log

The ini file contains unkown key: id
/nix/store/.../share/libinput failed to find data
Ignoring invalid config file
too many attempts to activate: giving up

The config file is empty
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.12-valve7, NixOS, 25.05 (Warbler), 25.05.20250116.5df4362`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/l9nb64iii15y0nr37qrs1cfm6rlpg6gh-source`
```

### Notify maintainers

@uninsane 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/377004
