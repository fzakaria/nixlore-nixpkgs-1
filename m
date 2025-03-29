From: "Oliverst8" <Oliverst8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovim: fails checkhealth because 'modifiable' is off
Date: Sat, 29 Mar 2025 09:22:02 +0000
Message-ID: <394243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394243
X-GitHub-Login: Oliverst8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

After updating to neovim 0.11 from neovim 0.10.4, I get the following error when running checkhealth
```sh
E5009: Invalid $VIMRUNTIME: /nix/store/ajy0mynx8lmp4dv9kdlpwczqrm1mwdac-neovim-unwrapped-0.11.0/share/nvim/runtime
Error executing lua: Vim:E21: Cannot make changes, 'modifiable' is off
stack traceback:
        [C]: in function 'append'
        ...m-unwrapped-0.11.0/share/nvim/runtime/lua/vim/health.lua:443: in function '_check'
        [string "<nvim>"]:1: in main chunk
```
This also happen when runnning nvim --clean

### Steps to reproduce

Updated to neovim 0.11
run
```
nvim --clean
```
run
```
:checkhealth
```
### Expected behaviour

The health check should succed

### Screenshots

![Image](https://github.com/user-attachments/assets/3e254050-7e77-4719-bbba-b8776819473b)

### Relevant log output
```console
E5009: Invalid $VIMRUNTIME: /nix/store/ajy0mynx8lmp4dv9kdlpwczqrm1mwdac-neovim-unwrapped-0.11.0/share/nvim/runtime
Error executing lua: Vim:E21: Cannot make changes, 'modifiable' is off
stack traceback:
        [C]: in function 'append'
        ...m-unwrapped-0.11.0/share/nvim/runtime/lua/vim/health.lua:443: in function '_check'
        [string "<nvim>"]:1: in main chunk
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.20, NixOS, 25.05 (Warbler), 25.05.20250327.5e5402e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/xb087rbbnw0fdmx86s8wm86rh7da5afi-source`

### Notify maintainers

@GaetanLepage  @khaneliman  @mrcjkb  @PerchunPak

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
GitHub: https://github.com/NixOS/nixpkgs/issues/394243
