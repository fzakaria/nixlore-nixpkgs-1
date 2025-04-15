From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/security/wrappers: pam may fail if one of the security wrappers has incorrect capabilities set
Date: Tue, 15 Apr 2025 18:15:19 +0000
Message-ID: <398934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398934
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

If one of the program wrapping fails, the entire `suid-sgid-wrappers.service` may fail.
Depending on where it fails, this can cause `unix_chkpwd` to be missing, and in turn, for any login to fail.
Because of this, this issue was very hard to debug. Especially since using `nixos-rebuild switch` does not break the system immediately, but only after a reboot.
https://github.com/NixOS/nixpkgs/blob/41bb44a543ea4c38b2bb5421c42e53437a4f1dc2/nixos/modules/security/wrappers/default.nix#L329

### Steps to reproduce

- Add an incorrect security wrapper, like:
  ```nix
  security.wrappers.fails = {
    source = "${pkgs.hello}/bin/hello";
    owner = "root";
    group = "root";
    capabilties = "cap_sys_nice+ep,cap_sys_nice+pie";
  };
  ```
- `nixos-rebuild boot`
- `reboot`
- Enjoy your broken system

### Expected behaviour

Only the broken wrapper remains broken

### Screenshots

_No response_

### Relevant log output
```console
avril 15 18:12:05 luke-skywalker-nixos suid-sgid-wrappers-start[2789]: fatal error: Invalid argument
avril 15 18:12:05 luke-skywalker-nixos suid-sgid-wrappers-start[2789]: usage: setcap [--license] [-f] [-h] [-n <rootid>] [-q] [-v] (-r|-|<caps>) <filename> [ ... (-r|-|<capsN>) <filenameN> ]
avril 15 18:12:05 luke-skywalker-nixos suid-sgid-wrappers-start[2789]:  Note <filename> must be a regular (non-symlink) file.
avril 15 18:12:05 luke-skywalker-nixos suid-sgid-wrappers-start[2789]:  -r          remove capability from file
avril 15 18:12:05 luke-skywalker-nixos suid-sgid-wrappers-start[2789]:  -           read capability text from stdin
avril 15 18:12:05 luke-skywalker-nixos suid-sgid-wrappers-start[2789]:  <capsN>     cap_from_text(3) formatted file capability
avril 15 18:12:05 luke-skywalker-nixos suid-sgid-wrappers-start[2789]:  [ Note: capsh --suggest="something..." might help you pick. ]
avril 15 18:12:05 luke-skywalker-nixos suid-sgid-wrappers-start[2789]:  --license   display the license info
avril 15 18:12:05 luke-skywalker-nixos suid-sgid-wrappers-start[2789]:  -f          force setting even when the capability is invalid
avril 15 18:12:05 luke-skywalker-nixos suid-sgid-wrappers-start[2789]:  -h          this message and exit status 0
avril 15 18:12:05 luke-skywalker-nixos suid-sgid-wrappers-start[2789]:  -n <rootid> write a user namespace (!= 0) limited capability
avril 15 18:12:05 luke-skywalker-nixos suid-sgid-wrappers-start[2789]:  -q          quietly
avril 15 18:12:05 luke-skywalker-nixos suid-sgid-wrappers-start[2789]:  -v          validate supplied capability matches file
avril 15 18:12:05 luke-skywalker-nixos suid-sgid-wrappers-start[2789]: argument: cap_setpcap,cap_sys_nice+ep,cap_sys_nice+pie
avril 15 18:12:05 luke-skywalker-nixos systemd[1]: suid-sgid-wrappers.service: Failed with result 'exit-code'.
avril 15 18:12:05 luke-skywalker-nixos systemd[1]: Failed to start Create SUID/SGID Wrappers
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.2-cachyos, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - nixpkgs: `/nix/store/wq80rglj41byc1bbzj3lfj7pgc3k738m-source`

### Notify maintainers

@infinisil (There aren't any specific OWNER on this module)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/398934
