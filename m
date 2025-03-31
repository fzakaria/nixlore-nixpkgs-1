From: "evyatark2" <evyatark2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/radicale: broken PAM auth plugin
Date: Mon, 31 Mar 2025 07:29:40 +0000
Message-ID: <394829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394829
X-GitHub-Login: evyatark2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Radicale's PAM plugin is currently broken for several reasons:

- `python3.pkgs.pam` is not installed as a dependency
- The NixOS module doesn't install a new PAM module with the name `radicale` (although this might be the user's responsibility)
- When the user installs the `radicale` PAM module using `security.pam` with `unixAuth = true` , Radicale still can't verify user passwords because:
  1. `pam_unix.so` uses the `setuid()` syscall which is restricted because of `SystemCallFilter=[ ... "~@privileged" ... ]`
  2. The process can't access `/etc/shadow` due to insufficient privileges (Can be fixed by using `SupplementaryGroups=["shadow"];` (see the comment in https://github.com/Kozea/Radicale/blob/master/radicale/auth/pam.py)

Of course, changing these the way I proposed could be a security issue that I am not entirely familiar with. I just listed the things I did to make it work.

### Steps to reproduce

Use `services.radicale.auth.type = "pam"`

### Expected behaviour

See above

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.21, NixOS, 25.05 (Warbler), 25.05pre776537.52faf482a388`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@dotlambda  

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
GitHub: https://github.com/NixOS/nixpkgs/issues/394829
