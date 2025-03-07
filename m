From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/dnsmasq: Service preStart ignores services.dnsmasq.resolveLocalQueries
Date: Fri, 07 Mar 2025 21:46:09 +0000
Message-ID: <388054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388054
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

The dnsmasq service preStart script includes the following line
```
touch /etc/dnsmasq-{conf,resolv}.conf
```
These files are only used if `services.dnsmasq.resolveLocalQueries = true`, however they are touched unconditionally. This command fails if /etc is read-only.

### Steps to reproduce

1. Build a system with the following config

```
  services.dnsmasq = {
    enable = true;
    resolveLocalQueries = false;
  };      

  system.etc.overlay = {
    enable = true;
    mutable = false;
  };
```

2. Observe that dnsmasq fails to start (see log output below)

### Expected behaviour

The command should be skipped if `services.dnsmasq.resolveLocalQueries = false`

### Screenshots

_No response_

### Relevant log output

```console
systemd[1]: Starting dnsmasq.service...
dnsmasq-pre-start[761]: touch: cannot touch '/etc/dnsmasq-conf.conf': Read-only file system
dnsmasq-pre-start[761]: touch: cannot touch '/etc/dnsmasq-resolv.conf': Read-only file system
systemd[1]: dnsmasq.service: Control process exited, code=exited, status=1/FAILURE
systemd[1]: dnsmasq.service: Failed with result 'exit-code'.
systemd[1]: Failed to start dnsmasq.service.
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.79, NixOS, 24.11 (Vicuna), 24.11.20250223.04ef94c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/qxm3knblqapg1463b1pwjn7isla5v164-source`


### Notify maintainers

@fpletz @globin 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/388054
