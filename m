From: "simaotwx" <simaotwx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd: missing systemd-sysupdated service
Date: Fri, 27 Jun 2025 10:02:43 +0000
Message-ID: <420485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420485
X-GitHub-Login: simaotwx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The systemd-sysupdated is documented here for version 257: https://www.freedesktop.org/software/systemd/man/257/systemd-sysupdated.service.html
And in the [PR 356818](https://github.com/NixOS/nixpkgs/pull/356818) it is explicitly mentioned:

> systemd-sysupdated has been added as system service, allowing unprivileged clients to update the system via D-Bus calls. Note that for now the systemd-sysupdated API is considered experimental, and is not considered stable yet.
> A new updatectl command-line tool can be used to control the service.

I checked the options and didn't find the service, nor is it mentioned anywhere in the [config](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/nixos/modules/system/boot/systemd/sysupdate.nix).

Can it be added or is there a workaround at the moment? I was expecting it to be there as I need to talk to the D-Bus interface it provides.

### Steps to reproduce

- Read official documentation https://www.freedesktop.org/software/systemd/man/257/systemd-sysupdated.service.html#
- Search [here](https://search.nixos.org/packages?channel=25.05&from=0&size=50&sort=relevance&type=packages&query=systemd-sysupdated) and [here](https://search.nixos.org/options?channel=25.05&size=50&sort=relevance&type=packages&query=systemd-sysupdated)
- Search in the code for "systemd-sysupdated"
- Nothing found, assume it's not in nixpkgs

### Expected behaviour

The service should exist and it should be possible to enable it through services.systemd-sysupdated.enable or systemd.sysupdated.enable

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2, NixOS, 25.05 (Warbler), 25.05.20250618.9ba04bd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/nj4pscwrcbmm7ib6zwpgsv47rnd9jrq2-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/420485
