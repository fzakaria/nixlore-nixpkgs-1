From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS modules should not set environment variables to executable names available in $PATH
Date: Mon, 13 May 2024 00:18:44 +0000
Message-ID: <311207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311207
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Executable names should not be used in environent variables, expected to be always available in PATH. Using `nix-shell --pure --keep EDITOR` where `EDITOR` environment variable is `nvim`, may make some software (like ranger file manager) that rely on thiese variables fail to run executable.

for these executables, which are already present on the system, `/run/current-system/sw/bin` directory should be used as an alternative.

I have found that these NixOS modules use executable names in environment variables
- [nixos/modules/programs/environment.nix:21](https://github.com/NixOS/nixpkgs/blob/238b3bd8537a96eca636c12758c5b4d338f85a56/nixos/modules/programs/environment.nix#L21) - `less`
- [nixos/modules/programs/environment.nix:22](https://github.com/NixOS/nixpkgs/blob/238b3bd8537a96eca636c12758c5b4d338f85a56/nixos/modules/programs/environment.nix#L22) - `nano`
- [nixos/modules/programs/neovim.nix:152](https://github.com/NixOS/nixpkgs/blob/238b3bd8537a96eca636c12758c5b4d338f85a56/nixos/modules/programs/neovim.nix#L152) - `nvim` - https://github.com/NixOS/nixpkgs/pull/310982
- [nixos/modules/programs/vim.nix:23](https://github.com/NixOS/nixpkgs/blob/238b3bd8537a96eca636c12758c5b4d338f85a56/nixos/modules/programs/vim.nix#L23) - `vim` - https://github.com/NixOS/nixpkgs/pull/311114
- [nixos/modules/services/editors/emacs.nix:88](https://github.com/NixOS/nixpkgs/blob/238b3bd8537a96eca636c12758c5b4d338f85a56/nixos/modules/services/editors/emacs.nix#L88) - `emacseditor` - https://github.com/NixOS/nixpkgs/pull/311157
- [nixos/modules/services/misc/disnix.nix:50](https://github.com/NixOS/nixpkgs/blob/238b3bd8537a96eca636c12758c5b4d338f85a56/nixos/modules/services/misc/disnix.nix#L50) - `disnix-client`

*This issue was originally merged with https://github.com/NixOS/nixpkgs/issues/312224 however I believe a separating it from this issue is better.*

### Steps To Reproduce

Steps to reproduce

#### Steps to reproduce the behaviour of dependency being in PATH

1. set an environment variable `SOMETHING` using `export` command to an executable that you have installed in system - `export SOMETHING=nvim`
2. verify that you can run it using environment variable - `$SOMETHING`
3. `nix-shell -p hello --pure --keep SOMETHING`
4. notice that you cannot run the executable through environment variable - `$SOMETHING`

*(bash shell is used here, but I am sure it will be reproducible with other shells)*

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311207
