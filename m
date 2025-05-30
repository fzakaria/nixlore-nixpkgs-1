From: "b1nhack" <b1nhack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git: sen-email miss IOSocketSSL and NetSSLeay perl libs
Date: Fri, 30 May 2025 20:13:11 +0000
Message-ID: <412462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412462
X-GitHub-Login: b1nhack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

when `sendemail.smtpEncryption = ssl`, `git send-email` not working, because of the missing of IOSocketSSL and NetSSLeay perl libs.

### Steps to reproduce

config:

```
[sendemail]
	smtpServer = xxx
	smtpUser = xxx
	smtpEncryption = ssl
	smtpServerPort = 465
	from = xxx
```

git send-email HEAD^

```
DEBUG: .../IO/Socket/SSL.pm:851: local error: SSL connect attempt failed error:0A000086:SSL routines::certificate verify failed
DEBUG: .../IO/Socket/SSL.pm:854: fatal SSL error: SSL connect attempt failed error:0A000086:SSL routines::certificate verify failed
```

### Expected behaviour

send email success

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.3.1) 2.28.1`
 - nixpkgs: `/nix/store/ixvvywbvyf8yx0v3bsdy46v0nyw2dcya-source`

### Notify maintainers

@primeos @wmertens @globin @kashw2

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
GitHub: https://github.com/NixOS/nixpkgs/issues/412462
