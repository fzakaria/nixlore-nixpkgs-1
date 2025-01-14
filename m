From: "cccslater" <cccslater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services.gvfs: 'pkexec not found' when nautilus uses gvfsd-admin
Date: Tue, 14 Jan 2025 12:23:14 +0000
Message-ID: <373718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373718
X-GitHub-Login: cccslater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When I enter `admin://` in nautilus it does this
![Image](https://github.com/user-attachments/assets/39df1d3b-0566-4f31-bc21-22c164887718)
instead of asking for a password.

I have polkit enabled and soteria running (manually, not as systemd unit because it fails -- separate issue, reported).


### Steps to reproduce

- enable gvfs
- install nautilus
- `nautilus admin://`
- check journalctl: "`gvfsd-admin: line 1: pkexec: command not found`"
- weep gently

### Expected behaviour

Password window should pop up

### Screenshots

_No response_

### Relevant log output

```console
ls -l /bin/sh: lrwxrwxrwx 1 root root 74 Jan 14 08:46 /bin/sh -> /nix/store/q2kxh6r1k8dw9cs9h0pshf0pyxph768i-bash-interactive-5.2p37/bin/sh

which pkexec: /run/wrappers/bin/pkexec

/bin/sh -c pkexec:
==== AUTHENTICATING FOR org.freedesktop.policykit.exec ====
Authentication is needed to run `/run/current-system/sw/bin/fish' as the super user
Authenticating as: ccc
Password: 
==== AUTHENTICATION COMPLETE ====
Welcome to fish, the friendly interactive shell
Type help for instructions on how to use fish

/bin/sh -c 'echo $PATH': /run/wrappers/bin:/home/ccc/.nix-profile/bin:/nix/profile/bin:/home/ccc/.local/state/nix/profile/bin:/etc/profiles/per-user/ccc/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin

strings /proc/$(pidof gvfsd)/environ | grep ^PATH= : PATH=/nix/store/lji0hh2w2rv6q9mal3vpxbg413d57vfd-systemd-256.8/bin/

Path above does not contain a pkexec
```

### Additional context

Lots of info from clever people here:
https://gitlab.gnome.org/GNOME/gvfs/-/issues/780

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.70, NixOS, 25.05 (Warbler), 25.05.20250110.130595e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `""`
 - nixpkgs: `/nix/store/cginla74w7h4gln9b3mva6l4nmj6gj30-source`

### Notify maintainers

@jtojnar 
@worldofpeace 

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373718
