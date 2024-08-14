From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aws-vault exec runs `bash` instead of `bashInteractive`
Date: Wed, 14 Aug 2024 17:05:14 +0000
Message-ID: <334665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334665
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
aws-vault exec runs `bash` instead of `bashInteractive`:
```
teto$ aws-vault exec --no-session awssandbox
Starting subshell /nix/store/m101dg80ngyjdb02g6jwy80sr7kzj26g-bash-5.2p26/bin/bash, use `exit` to exit the subshell
bash: shopt: progcomp: invalid shell option name
bash: set: vi: invalid option name
bash: /home/teto/.config/bash/bashrc.sh: No such file or directory
bash: builtin: complete: not a shell builtin
bash: builtin: complete: not a shell builtin
bash: builtin: complete: not a shell builtin
bash: builtin: complete: not a shell builtin
bind: command not found
bind: command not found
bind: command not found
```
I found the dependency via:
```
➜ nix why-depends --precise /nix/store/1bpzv22wkvab1clk7i0dpb8ljzm38s2p-aws-vault-7.2.0 /nix/store/m101dg80ngyjdb02g6jwy80sr7kzj26g-bash-5.2p26/bin/bash
/nix/store/1bpzv22wkvab1clk7i0dpb8ljzm38s2p-aws-vault-7.2.0
└───bin/aws-vault: …#! /nix/store/m101dg80ngyjdb02g6jwy80sr7kzj26g-bash-5.2p26/bin/bash -e.PATH=${…
```
### Expected behavior
have `aws-vault exec` launch bashInteractive

### Additional context
I hoped adding bashInteractive to buildInputs would let `patchShebangs` use it but it doesn't seem to be the case :'( How can I have patchShebang use bashInteractive instead of bash ?

### Notify maintainers

@zimbatm

### Metadata
nixos-unstable

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334665
