From: "Shobhit0109" <Shobhit0109@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mysql based packages: myqld_safe script is not getting generated correctly
Date: Fri, 21 Feb 2025 11:22:32 +0000
Message-ID: <383903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383903
X-GitHub-Login: Shobhit0109
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

mysqld_safe script is not getting generated correctly.

Error:
https://github.com/user-attachments/assets/4f0551b1-6e50-4ef1-9ca4-c15064c7e2cb

250221 16:45:08 mysqld_safe Logging to '/Users/shobhit.aggarwal/.config/mysql/PE-BGLR-360.err'.
/nix/store/cn9xc7man6c2g4lkv3kf6n3v91rj9q8b-mariadb-server-10.11.11/bin/mysqld_safe: line 844: syntax error near unexpected token `then'
/nix/store/cn9xc7man6c2g4lkv3kf6n3v91rj9q8b-mariadb-server-10.11.11/bin/mysqld_safe: line 844: `    then    # The pid contains a mysqld process'

Line causing error in script:

https://github.com/user-attachments/assets/9eff211a-0bf2-47a0-9d4c-3bd1483323cd

### Steps to reproduce

Having installing mysql80, mariadb using from both unstable and stable branch, same error is occuring.

command used-
nix shell

### Expected behaviour

Expected to start a server

### Additional context

Same error in home-manager using flakes.

nix.conf
auto-optimise-store = true
cores = 0
experimental-features = nix-command flakes dynamic-derivations git-hashing
extra-platforms = x86_64-darwin aarch64-darwin
extra-substituters = https://nix-community.cachix.org
extra-trusted-public-keys = cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY= nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs=
max-jobs = auto
preallocate-contents = true
system-features =

### System metadata

 - system: `"x86_64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

### Are you using nix-darwin?

No, I am not using nix-darwin.

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?
YES

---
GitHub: https://github.com/NixOS/nixpkgs/issues/383903
