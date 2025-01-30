From: "Jo-Blade" <Jo-Blade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghidra: don't ignore the GDK_SCALE variable to scale on Hidpi
Date: Thu, 30 Jan 2025 16:51:44 +0000
Message-ID: <378058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378058
X-GitHub-Login: Jo-Blade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Currently, ghidra ignore the GDK_SCALE environnement variable which is used on HiDPI to scale the UI. See https://github.com/NationalSecurityAgency/ghidra/issues/2159

The problem is because the value "-Dsun.java2d.uiScale=1" is forced in the file "support/launch.properties".
We may consider removing this line "VMARGS_LINUX=-Dsun.java2d.uiScale=1" (https://github.com/NationalSecurityAgency/ghidra/blob/e0fd708d30065d7bf5b04c65378af36d9e0625b1/Ghidra/RuntimeScripts/Common/support/launch.properties#L23) using a postPatch script?

### Steps to reproduce

Run ghidra on HiDPI screen. Display is far too small for use. Try to run "GDK_SCALE=2 ghidra", the scale does not change

### Expected behaviour

`GDK_SCALE=2 ghidra` should make the UI 2x bigger

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.10, NixOS, 24.11 (Vicuna), 24.11.713321.6a3ae7a5a12f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/378058
