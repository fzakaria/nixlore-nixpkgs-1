From: "ionutnechita" <ionutnechita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xe-daemon.service: bad-setting
Date: Wed, 05 Feb 2025 16:55:52 +0000
Message-ID: <379656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379656
X-GitHub-Login: ionutnechita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

```
systemctl status xe-daemon
○ xe-daemon.service
     Loaded: bad-setting (Reason: Unit xe-daemon.service has a bad unit file setting.)
     Active: inactive (dead)

feb 05 18:47:34 systemd[1]: xe-daemon.service: Service has no ExecStart=, ExecStop=, or SuccessAction=. Refusing.
feb 05 18:47:41 systemd[1]: xe-daemon.service: Service has no ExecStart=, ExecStop=, or SuccessAction=. Refusing.
feb 05 18:49:09 systemd[1]: xe-daemon.service: Service has no ExecStart=, ExecStop=, or SuccessAction=. Refusing.
feb 05 18:50:43 systemd[1]: xe-daemon.service: Service has no ExecStart=, ExecStop=, or SuccessAction=. Refusing.
```



### Steps to reproduce

```
//# nix-channel --list
nixos https://nixos.org/channels/nixos-unstable
```

```
cat hardware-configuration.nix
...
systemd.services."xe-daemon".enable = true;
...
```

### Expected behaviour

xe-daemon is started correctly

### Screenshots

_No response_

### Relevant log output

```console

/etc/systemd/system]# cat xe-daemon.service 
[Unit]

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/0cjgq2xj4xasv8rlr4kwxq3b0kmms3y2-glibc-locales-2.40-36/lib/locale/locale-archive"
Environment="PATH=/nix/store/pw26z7msfmv291jq1qpp8bbaprs5hkfk-coreutils-9.5/bin:/nix/store/pvl69q0l5fiiblvsqz3l424617b7lw89-findutils-4.10.0/bin:/nix/store/01dri6m7g4bx0kkd39pkgfpzpj3i7y86-gnugrep-3.11/bin:/nix/store/v93bdqf52x2r2lqijv0f7x3yhylwy957-gnused-4.9/bin:/nix/store/b5nslvx24h0b1m4iml7cykg4dwwf8b7k-systemd-257.2/bin:/nix/store/pw26z7msfmv291jq1qpp8bbaprs5hkfk-coreutils-9.5/sbin:/nix/store/pvl69q0l5fiiblvsqz3l424617b7lw89-findutils-4.10.0/sbin:/nix/store/01dri6m7g4bx0kkd39pkgfpzpj3i7y86-gnugrep-3.11/sbin:/nix/store/v93bdqf52x2r2lqijv0f7x3yhylwy957-gnused-4.9/sbin:/nix/store/b5nslvx24h0b1m4iml7cykg4dwwf8b7k-systemd-257.2/sbin"
Environment="TZDIR=/nix/store/i1lligvkms3cgz8wcb05px5xzlnnpzxb-tzdata-2024b/share/zoneinfo"



```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.12, NixOS, 25.05 (Warbler), 25.05beta747653.799ba5bffed0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/379656
