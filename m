From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: canon-cups-ufr2: Regression in packaging (driver does not function)
Date: Sun, 06 Apr 2025 21:24:12 +0000
Message-ID: <396654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396654
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I have a Canon MF753Cdw printer. I set it up on my laptop a couple of months ago. It uses `CNRCUPSMF750CZS.ppd` from the `canon-cups-ufr2` package.

I updated my nixpkgs version and the printer became unusable. After investigating the CUPS logs, I see this:

```
Apr 06 16:16:04 hermes cupsd[2442]: [Job 66] /nix/store/84igp5b3zwgvdxig4yb7jzbc8jm8rxj3-canon-cups-ufr2-6.00/bin/cnrsdrvufr2: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
```

This happened pretty recently, so I implicate #381315 as it's the only PR that touched the package in a while.

### Steps to reproduce

1. Set up a printer using a PPD from `canon-cups-ufr2`.
2. Set the CUPS log-level to `debug`.
3. Run `journalctl -u cups -e -b -f | egrep -v '(\[Client|subscriptions|BusyState|Saving|Notifications|Notifier|MarkDirty)'`.
4. Attempt to send a job to the printer and watch the log.

### Expected behaviour

The printer prints.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.7, NixOS, 25.05 (Warbler), 25.05.20250313.01f44b8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.0pre20241101_2e5759e3`
 - nixpkgs: `/nix/store/080nxzd0qcvxfsh02kk5bzisski6yw6a-source`

### Notify maintainers

@lluchs 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/396654
