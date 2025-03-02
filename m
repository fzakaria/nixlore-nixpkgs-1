From: "merrkry" <merrkry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pam_ssh_agent_auth: .so not working with PAM on aarch64-linux
Date: Sun, 02 Mar 2025 14:46:55 +0000
Message-ID: <386392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386392
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

PAM cannot auth via SSH agent successfully. According to the log, I assume there is likely compiling & packaging issue.

### Steps to reproduce

1. connect via SSH, with ssh key agent forwarded.
2. `sudo whoami`: auth failed (log see below), fallback to password auth
3. prompted with password, which works fine.

```nix
    security.pam = {
      services.sudo.sshAgentAuth = true;
      sshAgentAuth.enable = true;
    };
```

### Expected behaviour

Authentication via ssh agent should be successful.

### Screenshots

_No response_

### Relevant log output

```console
-- Boot c2a83acc0dc3419b964d71cabed5a3b0 --
Mar 02 15:37:25 corundum sudo[2075]: PAM unable to dlopen(/nix/store/bh9fnk50g6726nk4x6n5wz6xkkmb9390-pam_ssh_agent_auth-0.10.4/libexec/pam_ssh_agent_auth.so): /nix/store/bh9fnk50g6726nk4x6n5wz6xkkmb9390-pam_ssh_agent_auth-0.10.4/libexec/pam_ssh_agent_auth.so: undefined symbol: __multf3
Mar 02 15:37:25 corundum sudo[2075]: PAM adding faulty module: /nix/store/bh9fnk50g6726nk4x6n5wz6xkkmb9390-pam_ssh_agent_auth-0.10.4/libexec/pam_ssh_agent_auth.so
Mar 02 15:37:29 corundum sudo[2075]:  merrkry : TTY=pts/0 ; PWD=/home/merrkry ; USER=root ; COMMAND=/run/current-system/sw/bin/whoami
Mar 02 15:37:29 corundum sudo[2075]: pam_unix(sudo:session): session opened for user root(uid=0) by merrkry(uid=1000)
Mar 02 15:37:29 corundum sudo[2075]: pam_unix(sudo:session): session closed for user root
Mar 02 15:37:33 corundum sudo[2116]: PAM unable to dlopen(/nix/store/bh9fnk50g6726nk4x6n5wz6xkkmb9390-pam_ssh_agent_auth-0.10.4/libexec/pam_ssh_agent_auth.so): /nix/store/bh9fnk50g6726nk4x6n5wz6xkkmb9390-pam_ssh_agent_auth-0.10.4/libexec/pam_ssh_agent_auth.so: undefined symbol: __multf3
Mar 02 15:37:33 corundum sudo[2116]: PAM adding faulty module: /nix/store/bh9fnk50g6726nk4x6n5wz6xkkmb9390-pam_ssh_agent_auth-0.10.4/libexec/pam_ssh_agent_auth.so
Mar 02 15:37:33 corundum sudo[2116]:  merrkry : TTY=pts/0 ; PWD=/home/merrkry ; USER=root ; COMMAND=/run/current-system/sw/bin/journalctl -t sudo --no-pager
Mar 02 15:37:33 corundum sudo[2116]: pam_unix(sudo:session): session opened for user root(uid=0) by merrkry(uid=1000)
```

### Additional context

_No response_

### System metadata

```
 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.17, NixOS, 25.05 (Warbler), 25.05.20250301.303bd80`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: aarch64-linux
Additional system types: 
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/merrkry/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/merrkry/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/merrkry/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/merrkry/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/j85h94d65w48xsjqs10mrf410f8ar513-lix-2.91.1/share`
 - nixpkgs: `/nix/store/7g9h6nlrx5h1lwqy4ghxvbhb7imm3vcb-source`
```

### Notify maintainers

`meta.maintainers` is empty ...?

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
GitHub: https://github.com/NixOS/nixpkgs/issues/386392
