From: "Gabgobie" <Gabgobie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freeipa: passkey support missing
Date: Wed, 09 Apr 2025 11:58:42 +0000
Message-ID: <397347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397347
X-GitHub-Login: Gabgobie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

With version 4.11, the FreeIPA team has [added support for passkeys](https://www.freeipa.org/release-notes/4-11-0.html). I installed FreeIPA on my NixOS PC and enrolled it to the domain. It is possible to login using username and password, however, the necessary dependencies for logging in using a passkey seem to be missing.

Before coming here I assured myself if this is actually an issue with the package or if I made a mistake on the discourse forum: https://discourse.nixos.org/t/passkey-child-executable-missing/62740

The package in question: [pkgs/os-specific/linux/freeipa/default.nix](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/os-specific/linux/freeipa/default.nix)

### Steps to reproduce

1. Have a working FreeIPA domain
2. Install FreeIPA on your NixOS machine and enroll it to the domain
3. Try to create a new passkey (will fail due to missing dependency)
    - `ipa user-add-passkey --register`
4. Since step 3 failed, create the passkey from another machine
5. When trying to use the passkey during the login screen, NixOS will not make use of the passkey and entirely ignore its presence. You still need to login using your username and password.

### Expected behaviour

The ipa command for adding a passkey should run successfully and it should be possible to use the passkey later on to login.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

From what I understand, the IPA command is a wrapper around SSSD, which is doing the heavy lifting around the passkey. The issue may be that SSSD is compiled or packaged without passkey support.

FreeIPA troubleshooting section: https://freeipa.readthedocs.io/en/latest/designs/passkeys.html#troubleshooting-and-debugging

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.6.85, NixOS, 24.11 (Vicuna), 24.11.716687.bdb91860de2f`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.24.13`
- channels(root): `"nixos-24.11"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@s1341 
@benley 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/397347
