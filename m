From: "Bert-Proesmans" <Bert-Proesmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ipmitool: Warning IANA enterprise numbers file not found
Date: Mon, 19 May 2025 13:49:58 +0000
Message-ID: <408729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408729
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Executing ipmitool from a nix-shell produces a warning that the IANA enterprise-numbers file could not be found. I mention warning because the ipmitool return code does not indicate an error.
This file is included in the nix package recipe. I'm not sure what the exact impact is of this file missing.

### Steps to reproduce

1. Start nix shell with ipmitool package `nix shell nixpkgs#ipmitool`
2. Invoke random IPMI command, preferably one that normally works for return code validation
    - `echo "test" | ipmitool -H 10.0.0.1 -U USER -f /dev/stdin raw 0x30 0x70 0x66 0x01 0x00 0x13`
3. Observe warning message
    ```
    IANA PEN registry open failed: No such file or directory
    Failed to load entries from IANA PEN Registry
    ```

### Expected behaviour

No warning message

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

This occurs on the unstable and "25.05 beta" package index.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.28, NixOS, 25.05 (Warbler), 25.05.20250516.2e1496b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/zyyy0klbpllgzqcvgzqbcl1rz39q3x72-source`

### Notify maintainers

@fpletz, package maintainer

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
GitHub: https://github.com/NixOS/nixpkgs/issues/408729
