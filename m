From: "macaquinyho" <macaquinyho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freeipa: ipa-client-automount fails with No module named 'SSSDConfig'
Date: Mon, 10 Feb 2025 09:59:48 +0000
Message-ID: <380853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380853
X-GitHub-Login: macaquinyho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

I enrolled the host with `services.ipa` successfully.

It fails importing SSSDConfig when running `ipa-client-automount`.

### Steps to reproduce

When I try to enable the automount like so `ipa-client-automount --location=$LOCATION`
It fails:
```
Traceback (most recent call last):
  File "/nix/store/w19615qffdyv8nx1vrn1ckcf9q67ln8h-freeipa-4.12.3/bin/.ipa-client-automount-wrapped", line 25, in <module>
    from ipaclient.install.ipa_client_automount import main
  File "/nix/store/w19615qffdyv8nx1vrn1ckcf9q67ln8h-freeipa-4.12.3/lib/python3.12/site-packages/ipaclient/install/ipa_client_automount.py", line 33, in <module>
    import SSSDConfig
ModuleNotFoundError: No module named 'SSSDConfig'
```
### Expected behaviour

Successfull enrollment

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Is there another way of enrolling automount in NixOS? I couldn't find any documentation.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.76, NixOS, 24.11 (Vicuna), 24.11.20250208.a45fa36`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/wlicjyms3s5pnzi3hmsaysn000rmc6ls-source`

### Notify maintainers

@benley @s1341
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
GitHub: https://github.com/NixOS/nixpkgs/issues/380853
