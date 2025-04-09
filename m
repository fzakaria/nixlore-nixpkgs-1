From: "pathob" <pathob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/system/activationScripts: `specialfs` activation script always adds `remount` option even if not supported by mount
Date: Wed, 09 Apr 2025 15:19:42 +0000
Message-ID: <397401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397401
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

The `system.activationScripts.specialfs` activation script always automatically adds the `remount` option to all existing mounts. However, this doesn't make sense in many cases. One example are rclone mounts, where the `remount` option does not exist, which causes the activation script to fail.

https://github.com/NixOS/nixpkgs/blob/eb32dcf0542f0f008fc3259758a7114fefb4a38c/nixos/modules/system/activation/activation-script.nix#L313

I couldn't find a way to prevent this. Running an unmount service before would be an option, but I don't think this is how it should work.

### Steps to reproduce

For example, take the rclone example from the NixOS wiki:

https://wiki.nixos.org/wiki/Rclone#Configuration

And then change a configuration option so that the activation script runs again, which will then fail due to the added `remount` option that is not supported by rclone.

### Expected behaviour

Activation script runs successfully when chaning mount options

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.83, NixOS, 24.11 (Vicuna), 24.11.20250320.7105ae3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/qjmsdak7fhqc7pi922i2mgm45f7af9h8-source`
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/397401
