From: "rprije" <rprije@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: anydesk: missing libgtk libraries
Date: Tue, 17 Jun 2025 11:53:49 +0000
Message-ID: <417513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417513
X-GitHub-Login: rprije
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Attempting to launch anydesk fails due to missing libgtk shared libraries:

```console
$ anydesk 
/run/current-system/sw/bin/anydesk: error while loading shared libraries: libgtk-x11-2.0.so.0: cannot open shared object file: No such file or directory
```

This was working in 24.11

Full list of missing libs:

```console
$ grep wrapped $(which anydesk)
exec -a "$0" "/nix/store/dh6ahvw6d6c1w8dc045ppadwlkhasqc3-anydesk-6.3.3/bin/.anydesk-wrapped"  "$@" 
$ ldd /nix/store/dh6ahvw6d6c1w8dc045ppadwlkhasqc3-anydesk-6.3.3/bin/.anydesk-wrapped | grep not.found
	libgtk-x11-2.0.so.0 => not found
	libgdk-x11-2.0.so.0 => not found
```


### Steps to reproduce

```console
$ anydesk 
/run/current-system/sw/bin/anydesk: error while loading shared libraries: libgtk-x11-2.0.so.0: cannot open shared object file: No such file or directory
```

### Expected behaviour

Anydesk launches

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/vp09bj3hzpahny0ay3fnvx004bb179s3-nixos-23.11.1115.5de0b32be6e8/nixos`
```

### Notify maintainers

@shyim 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/417513
