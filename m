From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Login fails with `security.enableWrappers = false`
Date: Mon, 30 Dec 2024 16:21:12 +0000
Message-ID: <369441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369441
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

With `security.enableWrappers = false`, login fails because the `unix_chkpwd` binary is not found in the expected location:

```
pam_unix(login:account): helper binary execve failed: No such file or directory
```

PAM expects to find the helper in the wrapper directory, which does not exist:

```
$ grep -z /unix_chkpwd /nix/store/bxk2n72mwfb6jz9ppywqz2d0f4s3lxha-linux-pam-1.6.1/lib/security/pam_unix.so
/run/wrappers/bin/unix_chkpwd
```

## Steps To Reproduce

Steps to reproduce the behavior:

1. Build NixOS with `security.enableWrappers = false`.
2. Attempt to log in (e.g. set `services.getty.autologinUser = root`).
3. Login fails with the above error message printed in the journal.

## Expected behavior

When `security.enableWrappers = false`, the [linux-pam patch pointing to the wrapper directory](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/li/linux-pam/suid-wrapper-path.patch) should be excluded.

## Additional context

I am building a minimal system that does not need any form of privilege escalation, so it is fine if `unix_chkpwd` is not setuid. But it seems that several packages assume `security.enableWrappers = true`.

## Metadata

The affected system is an appliance that does not include the nix package manager. Here is the metadata from the build system (same architecture, and built from the same flake, so the same nixpkgs version):

 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.64, NixOS, 24.11 (Vicuna), 24.11.20241213.314e12b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/0xbni69flk8380w0apw4h640n37wn1i9-source`

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369441
