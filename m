From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cryptsetup: can't load `libcryptsetup-token-systemd*.so`
Date: Mon, 20 Jan 2025 16:10:49 +0000
Message-ID: <375335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375335
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

`cryptsetup luksDump` can't load required systemd libraries to show tokens enrolled with `systemd-cryptenroll`.

### Steps to reproduce

Run `cryptsetup luksDump --debug /dev/...`

### Expected behaviour

systemd tokens are dumped

### Screenshots

_No response_

### Relevant log output

```console
Tokens:
  0: systemd-fido2
# Trying to load libcryptsetup-token-systemd-fido2.so.
# libcryptsetup-token-systemd-fido2.so: cannot open shared object file: No such file or directory
        Keyslot:    0
  1: systemd-recovery
# Trying to load libcryptsetup-token-systemd-recovery.so.
# libcryptsetup-token-systemd-recovery.so: cannot open shared object file: No such file or directory
        Keyslot:    2
  2: systemd-fido2
# Trying to load libcryptsetup-token-systemd-fido2.so.
# libcryptsetup-token-systemd-fido2.so: cannot open shared object file: No such file or directory
        Keyslot:    1
```

### Additional context

_No response_

### System metadata

N/A

### Notify maintainers

@RaitoBezarius @NixOS/systemd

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
GitHub: https://github.com/NixOS/nixpkgs/issues/375335
