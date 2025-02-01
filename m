From: "a-chaudhari" <a-chaudhari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mdevctl: required directories do not exist
Date: Sat, 01 Feb 2025 21:10:46 +0000
Message-ID: <378646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378646
X-GitHub-Login: a-chaudhari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

running mdevctl results in an error:
```
Error: Required directory "/usr/lib/mdevctl/scripts.d/callouts" doesn't exist. This may indicate a packaging or installation error
```

It appears version 1.3.0 added additional directories.  accoring to the man page:
```
FILES
       /etc/mdevctl.d/*

       Configuration files are in one subdirectory per parent device and named by UUID.

       /usr/lib/mdevctl/scripts.d/callouts/*

       Scripts for pre/post/get call-out events. NOTE: these scripts were previously located at /etc/mdevctl.d/scripts.d/callouts/*, but that location is now deprecated.

       /usr/lib/mdevctl/scripts.d/notifiers/*

       Scripts for notification call-out events. NOTE: these scripts were previously located at /etc/mdevctl.d/scripts.d/notifiers/*, but that location is now deprecated.
```
manually creating the required directories allows the command to work correctly
```
sudo mkdir -p /usr/lib/mdevctl/scripts.d/notifiers
sudo mkdir -p /usr/lib/mdevctl/scripts.d/callouts
```

It appears 1.3.0 was reverted due to this error.  https://github.com/NixOS/nixpkgs/pull/283817    but was later re-upgraded automatically https://github.com/NixOS/nixpkgs/pull/285057

1.4.0 is in review for automatic upgrade as well.  https://github.com/NixOS/nixpkgs/pull/376562

### Steps to reproduce

```
  environment.systemPackages = with pkgs; [
    mdevctl
  ];

  programs.mdevctl.enable = true;
```

### Expected behaviour

mdevctl should run without an error

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.74, NixOS, 24.11 (Vicuna), 24.11.713818.59e618d90c06`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@edwtjo 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/378646
